import { CakemailClient } from '../client';
import { TokenManager } from '../auth/token-manager';
import { HttpClient } from '../http/client';

// Mock dependencies
jest.mock('../auth/token-manager');
jest.mock('../http/client');

describe('CakemailClient', () => {
  const config = {
    email: 'test@example.com',
    password: 'password123',
  };

  beforeEach(() => {
    jest.clearAllMocks();
  });

  describe('constructor', () => {
    it('should initialize with default base URL', () => {
      // eslint-disable-next-line @typescript-eslint/no-unused-vars
      const client = new CakemailClient(config);

      expect(TokenManager).toHaveBeenCalledWith({
        email: config.email,
        password: config.password,
        accessToken: undefined,
        refreshToken: undefined,
        expiresIn: undefined,
        scope: undefined,
        baseURL: 'https://api.cakemail.dev',
      });
    });

    it('should initialize with custom base URL', () => {
      const customConfig = {
        ...config,
        baseURL: 'https://custom.api.cakemail.com',
      };

      // eslint-disable-next-line @typescript-eslint/no-unused-vars
      const client = new CakemailClient(customConfig);

      expect(TokenManager).toHaveBeenCalledWith({
        email: config.email,
        password: config.password,
        accessToken: undefined,
        refreshToken: undefined,
        expiresIn: undefined,
        scope: undefined,
        baseURL: 'https://custom.api.cakemail.com',
      });
    });

    it('should initialize HTTP client with config', () => {
      const customConfig = {
        ...config,
        timeout: 60000,
        maxRetries: 5,
      };

      // eslint-disable-next-line @typescript-eslint/no-unused-vars
      const client = new CakemailClient(customConfig);

      expect(HttpClient).toHaveBeenCalledWith(
        expect.objectContaining({
          baseURL: 'https://api.cakemail.dev',
          timeout: 60000,
          maxRetries: 5,
        })
      );
    });

    it('should initialize all resource clients', () => {
      const client = new CakemailClient(config);

      expect(client.accounts).toBeDefined();
      expect(client.contacts).toBeDefined();
      expect(client.lists).toBeDefined();
      expect(client.campaigns).toBeDefined();
    });
  });

  describe('authenticate', () => {
    it('should call token manager authenticate', async () => {
      const mockAuthenticate = jest.fn().mockResolvedValue(undefined);
      (TokenManager as jest.Mock).mockImplementation(() => ({
        authenticate: mockAuthenticate,
        getTokenInfo: jest.fn(),
        clearCache: jest.fn(),
      }));

      const client = new CakemailClient(config);
      await client.authenticate();

      expect(mockAuthenticate).toHaveBeenCalled();
    });
  });

  describe('clearAuthCache', () => {
    it('should call token manager clearCache', () => {
      const mockClearCache = jest.fn();
      (TokenManager as jest.Mock).mockImplementation(() => ({
        authenticate: jest.fn(),
        getTokenInfo: jest.fn(),
        clearCache: mockClearCache,
      }));

      const client = new CakemailClient(config);
      client.clearAuthCache();

      expect(mockClearCache).toHaveBeenCalled();
    });
  });

  describe('getTokenInfo', () => {
    it('should return token info from token manager', () => {
      const mockTokenInfo = {
        isValid: true,
        expiresAt: Date.now() + 3600000,
        scope: 'read write',
      };

      const mockGetTokenInfo = jest.fn().mockReturnValue(mockTokenInfo);
      (TokenManager as jest.Mock).mockImplementation(() => ({
        authenticate: jest.fn(),
        getTokenInfo: mockGetTokenInfo,
        clearCache: jest.fn(),
      }));

      const client = new CakemailClient(config);
      const info = client.getTokenInfo();

      expect(mockGetTokenInfo).toHaveBeenCalled();
      expect(info).toEqual(mockTokenInfo);
    });
  });
});
