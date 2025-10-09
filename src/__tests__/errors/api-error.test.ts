import { CakemailAPIError } from '../../errors/api-error';
import { AxiosResponse } from 'axios';

describe('CakemailAPIError', () => {
  describe('fromResponse', () => {
    it('should create error from axios response', () => {
      const response = {
        status: 404,
        statusText: 'Not Found',
        data: {
          error: 'NotFound',
          message: 'Contact not found',
        },
        config: {},
        headers: {},
      } as AxiosResponse;

      const error = CakemailAPIError.fromResponse(response);

      expect(error).toBeInstanceOf(CakemailAPIError);
      expect(error.statusCode).toBe(404);
      expect(error.message).toBe('Contact not found');
      expect(error.responseBody).toEqual(response.data);
    });

    it('should handle response without error message', () => {
      const response = {
        status: 500,
        statusText: 'Internal Server Error',
        data: {},
        config: {},
        headers: {},
      } as AxiosResponse;

      const error = CakemailAPIError.fromResponse(response);

      expect(error.statusCode).toBe(500);
      expect(error.message).toBe('HTTP 500 error');
    });

    it('should handle string response data', () => {
      const response = {
        status: 400,
        statusText: 'Bad Request',
        data: 'Invalid input',
        config: {},
        headers: {},
      } as AxiosResponse;

      const error = CakemailAPIError.fromResponse(response);

      expect(error.statusCode).toBe(400);
      expect(error.message).toBe('HTTP 400 error');
    });
  });

  describe('getUserFriendlyMessage', () => {
    it('should return user-friendly message for 400', () => {
      const error = new CakemailAPIError('Invalid email format', 400, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Invalid request');
      expect(message).toContain('check your parameters');
    });

    it('should return user-friendly message for 401', () => {
      const error = new CakemailAPIError('Unauthorized', 401, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Authentication failed');
      expect(message).toContain('check your credentials');
    });

    it('should return user-friendly message for 403', () => {
      const error = new CakemailAPIError('Forbidden', 403, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Access denied');
      expect(message).toContain('permission');
    });

    it('should return user-friendly message for 404', () => {
      const error = new CakemailAPIError('Not found', 404, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Resource not found');
    });

    it('should return user-friendly message for 429', () => {
      const error = new CakemailAPIError('Too many requests', 429, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Rate limit exceeded');
      expect(message).toContain('wait before retrying');
    });

    it('should return user-friendly message for 500', () => {
      const error = new CakemailAPIError('Internal error', 500, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Cakemail service error');
      expect(message).toContain('try again later');
    });

    it('should return user-friendly message for 502', () => {
      const error = new CakemailAPIError('Bad gateway', 502, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Cakemail service error');
    });

    it('should return user-friendly message for 503', () => {
      const error = new CakemailAPIError('Service unavailable', 503, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('Cakemail service error');
    });

    it('should return generic message for unknown status code', () => {
      const error = new CakemailAPIError('Unknown error', 418, {});
      const message = error.getUserFriendlyMessage();
      expect(message).toContain('API error (418)');
      expect(message).toContain('Unknown error');
    });
  });
});
