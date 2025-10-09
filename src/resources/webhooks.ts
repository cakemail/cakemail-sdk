import { HttpClient } from '../http/client';
import {
  Webhook,
  CreateWebhookResponse,
  WebhookResponse,
  CreateWebhookRequest,
  UpdateWebhookRequest,
  ListWebhooksParams,
  PaginatedResponse,
  WebhookPayload,
} from '../types';
import crypto from 'crypto';

/**
 * Webhooks API client
 */
export class WebhooksClient {
  constructor(private http: HttpClient) {}

  /**
   * List all webhooks
   */
  async list(params?: ListWebhooksParams): Promise<PaginatedResponse<Webhook>> {
    return this.http.get<PaginatedResponse<Webhook>>('/webhooks', { params });
  }

  /**
   * Get a specific webhook by ID
   */
  async get(webhookId: string | number): Promise<WebhookResponse> {
    return this.http.get<WebhookResponse>(`/webhooks/${webhookId}`);
  }

  /**
   * Create a new webhook
   * Note: The response does not include the signature. Use get() to retrieve it.
   */
  async create(data: CreateWebhookRequest): Promise<CreateWebhookResponse> {
    return this.http.post<CreateWebhookResponse>('/webhooks', data);
  }

  /**
   * Update an existing webhook
   */
  async update(webhookId: string | number, data: UpdateWebhookRequest): Promise<WebhookResponse> {
    return this.http.patch<WebhookResponse>(`/webhooks/${webhookId}`, data);
  }

  /**
   * Archive a webhook (disable without deleting)
   */
  async archive(webhookId: string | number): Promise<WebhookResponse> {
    return this.http.post<WebhookResponse>(`/webhooks/${webhookId}/archive`);
  }

  /**
   * Unarchive a webhook (re-enable)
   */
  async unarchive(webhookId: string | number): Promise<WebhookResponse> {
    return this.http.post<WebhookResponse>(`/webhooks/${webhookId}/unarchive`);
  }

  /**
   * Verify webhook signature using HMAC-SHA256
   *
   * @param rawBody - The raw request body as a string or Buffer
   * @param signature - The x-signature header value from the webhook request
   * @param secret - The webhook secret key from the webhook configuration
   * @returns true if signature is valid, false otherwise
   *
   * @example
   * ```typescript
   * const isValid = webhooks.verifySignature(
   *   req.rawBody,
   *   req.headers['x-signature'],
   *   webhookSecret
   * );
   *
   * if (!isValid) {
   *   throw new Error('Invalid webhook signature');
   * }
   * ```
   */
  verifySignature(
    rawBody: string | Buffer,
    signature: string,
    secret: string
  ): boolean {
    try {
      const hash = crypto
        .createHmac('sha256', secret)
        .update(rawBody)
        .digest('base64');

      return hash === signature;
    } catch (error) {
      return false;
    }
  }

  /**
   * Parse and validate a webhook payload
   *
   * @param rawBody - The raw request body
   * @param signature - The x-signature header
   * @param secret - The webhook secret key
   * @returns The parsed webhook payload
   * @throws Error if signature is invalid or payload cannot be parsed
   *
   * @example
   * ```typescript
   * try {
   *   const payload = webhooks.parsePayload(
   *     req.rawBody,
   *     req.headers['x-signature'],
   *     webhookSecret
   *   );
   *
   *   console.log('Event:', payload.event);
   *   console.log('Data:', payload.data);
   * } catch (error) {
   *   console.error('Invalid webhook:', error.message);
   * }
   * ```
   */
  parsePayload<T = any>(
    rawBody: string | Buffer,
    signature: string,
    secret: string
  ): WebhookPayload<T> {
    // Verify signature first
    if (!this.verifySignature(rawBody, signature, secret)) {
      throw new Error('Invalid webhook signature');
    }

    // Parse JSON payload
    try {
      const bodyString = Buffer.isBuffer(rawBody) ? rawBody.toString('utf8') : rawBody;
      return JSON.parse(bodyString) as WebhookPayload<T>;
    } catch (error) {
      throw new Error(`Failed to parse webhook payload: ${error instanceof Error ? error.message : 'Unknown error'}`);
    }
  }
}
