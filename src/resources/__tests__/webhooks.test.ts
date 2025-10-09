import { WebhooksClient } from '../webhooks';
import { HttpClient } from '../../http/client';

describe('WebhooksClient', () => {
  let mockHttpClient: jest.Mocked<HttpClient>;
  let webhooksClient: WebhooksClient;

  beforeEach(() => {
    mockHttpClient = {
      get: jest.fn(),
      post: jest.fn(),
      patch: jest.fn(),
      delete: jest.fn(),
    } as any;

    webhooksClient = new WebhooksClient(mockHttpClient);
  });

  describe('list', () => {
    it('should list webhooks with default parameters', async () => {
      const mockResponse = {
        data: [
          {
            id: 1,
            status: 'active',
            event: 'Email.Opened',
            url: 'https://example.com/webhook',
            archived_at: null,
          },
        ],
        count: 1,
      };

      mockHttpClient.get.mockResolvedValue(mockResponse);

      const result = await webhooksClient.list();

      expect(mockHttpClient.get).toHaveBeenCalledWith('/webhooks', { params: undefined });
      expect(result).toEqual(mockResponse);
    });

    it('should list webhooks with pagination parameters', async () => {
      const mockResponse = {
        data: [],
        count: 0,
      };

      mockHttpClient.get.mockResolvedValue(mockResponse);

      const params = {
        page: 2,
        per_page: 50,
        with_archived: true,
        with_count: true,
      };

      await webhooksClient.list(params);

      expect(mockHttpClient.get).toHaveBeenCalledWith('/webhooks', { params });
    });

    it('should list webhooks with account_id filter', async () => {
      const mockResponse = { data: [], count: 0 };

      mockHttpClient.get.mockResolvedValue(mockResponse);

      await webhooksClient.list({ account_id: 123 });

      expect(mockHttpClient.get).toHaveBeenCalledWith('/webhooks', { params: { account_id: 123 } });
    });
  });

  describe('get', () => {
    it('should get a specific webhook', async () => {
      const mockResponse = {
        id: 'X1qRXqz1upM9',
        signature: {
          key: 'secret-key-123',
          hash_function: 'sha256' as const,
        },
        data: {
          id: 'X1qRXqz1upM9',
          status: 'active' as const,
          event: 'Email.Clicked' as const,
          url: 'https://example.com/webhook',
          archived_at: null,
          rate_limit: 10,
          rate_limit_period: 'minute' as const,
        },
      };

      mockHttpClient.get.mockResolvedValue(mockResponse);

      const result = await webhooksClient.get('X1qRXqz1upM9');

      expect(mockHttpClient.get).toHaveBeenCalledWith('/webhooks/X1qRXqz1upM9');
      expect(result).toEqual(mockResponse);
      expect(result.signature.key).toBe('secret-key-123');
    });
  });

  describe('create', () => {
    it('should create a webhook', async () => {
      const createData = {
        event: 'Email.Opened' as const,
        url: 'https://example.com/webhook',
        rate_limit: 10,
        rate_limit_period: 'minute' as const,
      };

      const mockResponse = {
        id: 'X1qRXqz1upM9',
        data: {
          id: 'X1qRXqz1upM9',
          status: 'active' as const,
          event: 'Email.Opened' as const,
          url: 'https://example.com/webhook',
          archived_at: null,
          rate_limit: 10,
          rate_limit_period: 'minute' as const,
        },
      };

      mockHttpClient.post.mockResolvedValue(mockResponse);

      const result = await webhooksClient.create(createData);

      expect(mockHttpClient.post).toHaveBeenCalledWith('/webhooks', createData);
      expect(result).toEqual(mockResponse);
      expect(result.id).toBe('X1qRXqz1upM9');
      expect(result.data.event).toBe('Email.Opened');
    });

    it('should create a webhook without rate limiting', async () => {
      const createData = {
        event: 'Contact.Added' as const,
        url: 'https://example.com/contacts-webhook',
      };

      const mockResponse = {
        id: 'Y2pSYqz2vpN0',
        data: {
          id: 'Y2pSYqz2vpN0',
          status: 'active' as const,
          event: 'Contact.Added' as const,
          url: 'https://example.com/contacts-webhook',
          archived_at: null,
        },
      };

      mockHttpClient.post.mockResolvedValue(mockResponse);

      const result = await webhooksClient.create(createData);

      expect(result.data.rate_limit).toBeUndefined();
    });
  });

  describe('update', () => {
    it('should update a webhook', async () => {
      const updateData = {
        url: 'https://new-example.com/webhook',
        rate_limit: 20,
      };

      const mockResponse = {
        id: 1,
        signature: { key: 'secret', hash_function: 'sha256' as const },
        data: {
          id: 1,
          status: 'active' as const,
          event: 'Email.Opened' as const,
          url: 'https://new-example.com/webhook',
          archived_at: null,
          rate_limit: 20,
          rate_limit_period: 'minute' as const,
        },
      };

      mockHttpClient.patch.mockResolvedValue(mockResponse);

      const result = await webhooksClient.update(1, updateData);

      expect(mockHttpClient.patch).toHaveBeenCalledWith('/webhooks/1', updateData);
      expect(result).toEqual(mockResponse);
    });
  });

  describe('archive', () => {
    it('should archive a webhook', async () => {
      const mockResponse = {
        id: 1,
        signature: { key: 'secret', hash_function: 'sha256' as const },
        data: {
          id: 1,
          status: 'archived' as const,
          event: 'Email.Opened' as const,
          url: 'https://example.com/webhook',
          archived_at: '2025-01-01T00:00:00Z',
        },
      };

      mockHttpClient.post.mockResolvedValue(mockResponse);

      const result = await webhooksClient.archive(1);

      expect(mockHttpClient.post).toHaveBeenCalledWith('/webhooks/1/archive');
      expect(result.data.status).toBe('archived');
      expect(result.data.archived_at).toBeTruthy();
    });
  });

  describe('unarchive', () => {
    it('should unarchive a webhook', async () => {
      const mockResponse = {
        id: 1,
        signature: { key: 'secret', hash_function: 'sha256' as const },
        data: {
          id: 1,
          status: 'active' as const,
          event: 'Email.Opened' as const,
          url: 'https://example.com/webhook',
          archived_at: null,
        },
      };

      mockHttpClient.post.mockResolvedValue(mockResponse);

      const result = await webhooksClient.unarchive(1);

      expect(mockHttpClient.post).toHaveBeenCalledWith('/webhooks/1/unarchive');
      expect(result.data.status).toBe('active');
      expect(result.data.archived_at).toBeNull();
    });
  });

  describe('verifySignature', () => {
    it('should verify a valid signature', () => {
      const secret = 'test-secret-key';
      const payload = '{"event":"Email.Opened","data":{}}';

      // Generate a valid signature
      const crypto = require('crypto');
      const expectedSignature = crypto
        .createHmac('sha256', secret)
        .update(payload)
        .digest('base64');

      const isValid = webhooksClient.verifySignature(payload, expectedSignature, secret);

      expect(isValid).toBe(true);
    });

    it('should reject an invalid signature', () => {
      const secret = 'test-secret-key';
      const payload = '{"event":"Email.Opened","data":{}}';
      const invalidSignature = 'invalid-signature';

      const isValid = webhooksClient.verifySignature(payload, invalidSignature, secret);

      expect(isValid).toBe(false);
    });

    it('should verify signature with Buffer payload', () => {
      const secret = 'test-secret-key';
      const payload = Buffer.from('{"event":"Email.Opened","data":{}}');

      const crypto = require('crypto');
      const expectedSignature = crypto
        .createHmac('sha256', secret)
        .update(payload)
        .digest('base64');

      const isValid = webhooksClient.verifySignature(payload, expectedSignature, secret);

      expect(isValid).toBe(true);
    });

    it('should handle signature verification errors gracefully', () => {
      const isValid = webhooksClient.verifySignature('test', 'sig', null as any);

      expect(isValid).toBe(false);
    });
  });

  describe('parsePayload', () => {
    it('should parse and validate a webhook payload', () => {
      const secret = 'test-secret-key';
      const payloadData = {
        event: 'Email.Opened',
        account_id: 123,
        created_on: 1627069315,
        data: {
          message_id: 'msg-123',
          recipient: 'user@example.com',
        },
      };
      const payload = JSON.stringify(payloadData);

      const crypto = require('crypto');
      const signature = crypto
        .createHmac('sha256', secret)
        .update(payload)
        .digest('base64');

      const result = webhooksClient.parsePayload(payload, signature, secret);

      expect(result).toEqual(payloadData);
      expect(result.event).toBe('Email.Opened');
      expect(result.account_id).toBe(123);
    });

    it('should throw error for invalid signature', () => {
      const payload = JSON.stringify({ event: 'Email.Opened' });

      expect(() => {
        webhooksClient.parsePayload(payload, 'invalid-sig', 'secret');
      }).toThrow('Invalid webhook signature');
    });

    it('should throw error for malformed JSON', () => {
      const secret = 'test-secret-key';
      const payload = 'not-valid-json';

      const crypto = require('crypto');
      const signature = crypto
        .createHmac('sha256', secret)
        .update(payload)
        .digest('base64');

      expect(() => {
        webhooksClient.parsePayload(payload, signature, secret);
      }).toThrow('Failed to parse webhook payload');
    });
  });
});
