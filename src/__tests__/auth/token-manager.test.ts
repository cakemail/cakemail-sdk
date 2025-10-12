import axios from 'axios';
import MockAdapter from 'axios-mock-adapter';
import { TokenManager } from '../../auth/token-manager';
import { CakemailAuthError, CakemailMFARequiredError } from '../../errors';

describe('TokenManager', () => {
  let mock: MockAdapter;
  const baseURL = 'https://api.cakemail.dev';
  const email = 'test@example.com';
  const password = 'password123';

  beforeEach(() => {
    mock = new MockAdapter(axios);
  });

  afterEach(() => {
    mock.restore();
  });

  describe('authenticate', () => {
    it('should authenticate successfully', async () => {
      const tokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').reply(200, tokenResponse);

      const manager = new TokenManager(email, password, baseURL);
      await manager.authenticate();

      const tokenInfo = manager.getTokenInfo();
      expect(tokenInfo.isValid).toBe(true);
      expect(tokenInfo.scope).toBe('read write');
    });

    it('should throw MFA error when MFA is required', async () => {
      const challengeResponse = {
        challenge: 'mfa_challenge_123',
        message: 'MFA required',
      };

      mock.onPost('/token').reply(200, challengeResponse);

      const manager = new TokenManager(email, password, baseURL);

      await expect(manager.authenticate()).rejects.toThrow(
        CakemailMFARequiredError
      );
    });

    it('should throw auth error on 401', async () => {
      mock.onPost('/token').reply(401, {
        error: 'Unauthorized',
        message: 'Invalid credentials',
      });

      const manager = new TokenManager(email, password, baseURL);

      await expect(manager.authenticate()).rejects.toThrow(CakemailAuthError);
    });

    it('should throw auth error on network failure', async () => {
      mock.onPost('/token').networkError();

      const manager = new TokenManager(email, password, baseURL);

      await expect(manager.authenticate()).rejects.toThrow(CakemailAuthError);
    });

    it('should correctly encode email addresses with + character', async () => {
      const emailWithPlus = 'test+tag@example.com';
      const tokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').reply((config) => {
        // Verify the request body contains properly encoded email
        const body = config.data;
        // URLSearchParams should handle the encoding properly when passed directly
        expect(body.toString()).toContain('test%2Btag%40example.com'); // + should be %2B, not space
        return [200, tokenResponse];
      });

      const manager = new TokenManager(emailWithPlus, password, baseURL);
      await manager.authenticate();

      const tokenInfo = manager.getTokenInfo();
      expect(tokenInfo.isValid).toBe(true);
    });
  });

  describe('refreshToken', () => {
    it('should refresh token successfully', async () => {
      const initialTokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      const refreshedTokenResponse = {
        access_token: 'new_access_token_456',
        refresh_token: 'new_refresh_token_456',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').replyOnce(200, initialTokenResponse);
      mock.onPost('/token').replyOnce(200, refreshedTokenResponse);

      const manager = new TokenManager(email, password, baseURL);
      await manager.authenticate();

      await manager.refreshToken();

      const token = await manager.getValidToken();
      expect(token).toBe('new_access_token_456');
    });

    it('should throw error when no refresh token available', async () => {
      const manager = new TokenManager(email, password, baseURL);

      await expect(manager.refreshToken()).rejects.toThrow(
        'No refresh token available'
      );
    });

    it('should throw error on 401 during refresh', async () => {
      const initialTokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').replyOnce(200, initialTokenResponse);
      mock.onPost('/token').replyOnce(401, {
        error: 'Unauthorized',
        message: 'Refresh token expired',
      });

      const manager = new TokenManager(email, password, baseURL);
      await manager.authenticate();

      await expect(manager.refreshToken()).rejects.toThrow(
        'Refresh token expired or invalid'
      );
    });
  });

  describe('getValidToken', () => {
    it('should return cached token if valid', async () => {
      const tokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').reply(200, tokenResponse);

      const manager = new TokenManager(email, password, baseURL);
      const token1 = await manager.getValidToken();
      const token2 = await manager.getValidToken();

      expect(token1).toBe('access_token_123');
      expect(token2).toBe('access_token_123');
      expect(mock.history.post.length).toBe(1); // Only one auth call
    });

    it('should authenticate if no token cached', async () => {
      const tokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').reply(200, tokenResponse);

      const manager = new TokenManager(email, password, baseURL);
      const token = await manager.getValidToken();

      expect(token).toBe('access_token_123');
    });

    it('should refresh token if expired', async () => {
      const initialTokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: -100, // Already expired
        scope: 'read write',
      };

      const refreshedTokenResponse = {
        access_token: 'new_access_token_456',
        refresh_token: 'new_refresh_token_456',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').replyOnce(200, initialTokenResponse);
      mock.onPost('/token').replyOnce(200, refreshedTokenResponse);

      const manager = new TokenManager(email, password, baseURL);
      await manager.authenticate();

      const token = await manager.getValidToken();
      expect(token).toBe('new_access_token_456');
    });
  });

  describe('clearCache', () => {
    it('should clear cached token', async () => {
      const tokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').reply(200, tokenResponse);

      const manager = new TokenManager(email, password, baseURL);
      await manager.authenticate();

      manager.clearCache();

      const tokenInfo = manager.getTokenInfo();
      expect(tokenInfo.isValid).toBe(false);
    });
  });

  describe('getTokenInfo', () => {
    it('should return token info when token exists', async () => {
      const tokenResponse = {
        access_token: 'access_token_123',
        refresh_token: 'refresh_token_123',
        token_type: 'Bearer',
        expires_in: 3600,
        scope: 'read write',
      };

      mock.onPost('/token').reply(200, tokenResponse);

      const manager = new TokenManager(email, password, baseURL);
      await manager.authenticate();

      const info = manager.getTokenInfo();
      expect(info.isValid).toBe(true);
      expect(info.scope).toBe('read write');
      expect(info.expiresAt).toBeDefined();
    });

    it('should return invalid when no token cached', () => {
      const manager = new TokenManager(email, password, baseURL);
      const info = manager.getTokenInfo();

      expect(info.isValid).toBe(false);
      expect(info.expiresAt).toBeUndefined();
      expect(info.scope).toBeUndefined();
    });
  });
});
