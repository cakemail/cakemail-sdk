import { AccountsClient } from '../../resources/accounts';
import { HttpClient } from '../../http/client';
import { Account, CreateAccountRequest, UpdateAccountRequest } from '../../types';

describe('AccountsClient', () => {
  let mockHttpClient: jest.Mocked<HttpClient>;
  let accountsClient: AccountsClient;

  beforeEach(() => {
    mockHttpClient = {
      get: jest.fn(),
      post: jest.fn(),
      patch: jest.fn(),
      delete: jest.fn(),
    } as any;

    accountsClient = new AccountsClient(mockHttpClient);
  });

  describe('getSelf', () => {
    it('should get current account', async () => {
      const mockAccount: Account = {
        id: 1,
        name: 'Test Account',
        primary_email: 'test@example.com',
        status: 'active' as any,
        account_type: 'standalone' as any,
        parent_account_id: null,
        language: 'en',
        timezone: 'UTC',
        currency: 'USD',
        settings: {},
        created_on: '2024-01-01T00:00:00Z',
        updated_on: '2024-01-01T00:00:00Z',
      };

      mockHttpClient.get.mockResolvedValue(mockAccount);

      const result = await accountsClient.getSelf();

      expect(mockHttpClient.get).toHaveBeenCalledWith('/accounts/self');
      expect(result).toEqual(mockAccount);
    });
  });

  describe('get', () => {
    it('should get account by ID', async () => {
      const mockAccount: Account = {
        id: 123,
        name: 'Test Account',
        primary_email: 'test@example.com',
        status: 'active' as any,
        account_type: 'standalone' as any,
        parent_account_id: null,
        language: 'en',
        timezone: 'UTC',
        currency: 'USD',
        settings: {},
        created_on: '2024-01-01T00:00:00Z',
        updated_on: '2024-01-01T00:00:00Z',
      };

      mockHttpClient.get.mockResolvedValue(mockAccount);

      const result = await accountsClient.get(123);

      expect(mockHttpClient.get).toHaveBeenCalledWith('/accounts/123');
      expect(result).toEqual(mockAccount);
    });

    it('should include account_id in query params when provided', async () => {
      const mockAccount: Account = {
        id: 123,
        name: 'Test Account',
        primary_email: 'test@example.com',
        status: 'active' as any,
        account_type: 'standalone' as any,
        parent_account_id: null,
        language: 'en',
        timezone: 'UTC',
        currency: 'USD',
        settings: {},
        created_on: '2024-01-01T00:00:00Z',
        updated_on: '2024-01-01T00:00:00Z',
      };

      mockHttpClient.get.mockResolvedValue(mockAccount);

      const result = await accountsClient.get(123, { accountId: 456 });

      expect(mockHttpClient.get).toHaveBeenCalledWith(
        '/accounts/123?account_id=456'
      );
      expect(result).toEqual(mockAccount);
    });
  });

  describe('list', () => {
    it('should list accounts with pagination', async () => {
      const mockResponse = {
        data: [],
        total: 0,
        page: 1,
        per_page: 20,
        next_page: null,
        previous_page: null,
      };

      mockHttpClient.get.mockResolvedValue(mockResponse);

      const result = await accountsClient.list({ page: 1, per_page: 20 });

      expect(mockHttpClient.get).toHaveBeenCalledWith('/accounts', {
        params: { page: 1, per_page: 20 },
      });
      expect(result).toEqual(mockResponse);
    });

    it('should filter out undefined parameters', async () => {
      const mockResponse = {
        data: [],
        total: 0,
        page: 1,
        per_page: 20,
        next_page: null,
        previous_page: null,
      };

      mockHttpClient.get.mockResolvedValue(mockResponse);

      await accountsClient.list({
        page: 1,
        per_page: undefined,
        status: 'active' as any,
      });

      expect(mockHttpClient.get).toHaveBeenCalledWith('/accounts', {
        params: { page: 1, status: 'active' },
      });
    });
  });

  describe('create', () => {
    it('should create a new account', async () => {
      const createRequest: CreateAccountRequest = {
        name: 'New Account',
        primary_email: 'new@example.com',
      };

      const mockAccount: Account = {
        id: 789,
        name: 'New Account',
        primary_email: 'new@example.com',
        status: 'active' as any,
        account_type: 'standalone' as any,
        parent_account_id: null,
        language: 'en',
        timezone: 'UTC',
        currency: 'USD',
        settings: {},
        created_on: '2024-01-01T00:00:00Z',
        updated_on: '2024-01-01T00:00:00Z',
      };

      mockHttpClient.post.mockResolvedValue(mockAccount);

      const result = await accountsClient.create(createRequest);

      expect(mockHttpClient.post).toHaveBeenCalledWith(
        '/accounts',
        createRequest
      );
      expect(result).toEqual(mockAccount);
    });
  });

  describe('update', () => {
    it('should update an account', async () => {
      const updateRequest: UpdateAccountRequest = {
        name: 'Updated Name',
      };

      const mockAccount: Account = {
        id: 123,
        name: 'Updated Name',
        primary_email: 'test@example.com',
        status: 'active' as any,
        account_type: 'standalone' as any,
        parent_account_id: null,
        language: 'en',
        timezone: 'UTC',
        currency: 'USD',
        settings: {},
        created_on: '2024-01-01T00:00:00Z',
        updated_on: '2024-01-01T00:00:00Z',
      };

      mockHttpClient.patch.mockResolvedValue(mockAccount);

      const result = await accountsClient.update(123, updateRequest);

      expect(mockHttpClient.patch).toHaveBeenCalledWith(
        '/accounts/123',
        updateRequest
      );
      expect(result).toEqual(mockAccount);
    });
  });

  describe('delete', () => {
    it('should delete an account', async () => {
      mockHttpClient.delete.mockResolvedValue(undefined);

      await accountsClient.delete(123);

      expect(mockHttpClient.delete).toHaveBeenCalledWith('/accounts/123');
    });
  });

  describe('getChildren', () => {
    it('should get child accounts', async () => {
      const mockResponse = {
        data: [],
        total: 0,
        page: 1,
        per_page: 20,
        next_page: null,
        previous_page: null,
      };

      mockHttpClient.get.mockResolvedValue(mockResponse);

      const result = await accountsClient.getChildren(123);

      expect(mockHttpClient.get).toHaveBeenCalledWith(
        '/accounts/123/children',
        { params: {} }
      );
      expect(result).toEqual(mockResponse);
    });
  });
});
