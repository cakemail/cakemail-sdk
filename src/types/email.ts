/**
 * Email API v2 types
 */

/**
 * Email recipient
 */
export interface EmailRecipient {
  email: string;
  name?: string;
}

/**
 * Email attachment
 */
export interface EmailAttachment {
  content: string; // Base64-encoded content
  filename: string;
  type?: string; // MIME type
}

/**
 * Email personalization/merge variables
 */
export interface EmailPersonalization {
  [key: string]: string | number | boolean;
}

/**
 * Submit email request
 */
export interface SubmitEmailRequest {
  sender: EmailRecipient;
  recipient: EmailRecipient;
  subject: string;
  html_body?: string;
  text_body?: string;
  reply_to?: EmailRecipient;
  cc?: EmailRecipient[];
  bcc?: EmailRecipient[];
  attachments?: EmailAttachment[];
  headers?: Record<string, string>;
  tracking?: {
    opens?: boolean;
    clicks?: boolean;
  };
  tags?: string[];
  metadata?: Record<string, any>;
}

/**
 * Email status
 */
export type EmailStatus =
  | 'submitted'
  | 'queued'
  | 'delivered'
  | 'rejected'
  | 'error'
  | 'open'
  | 'click'
  | 'bounce'
  | 'spam'
  | 'unsubscribe'
  | 'global_unsubscribe';

/**
 * Email response
 */
export interface Email {
  id: string;
  status: EmailStatus;
  sender: EmailRecipient;
  recipient: EmailRecipient;
  subject: string;
  tags?: string[];
  metadata?: Record<string, any>;
  submitted_at: string;
  updated_at: string;
}

/**
 * Submit email response
 */
export interface SubmitEmailResponse {
  id: string;
  status: EmailStatus;
  submitted_at: string;
}

/**
 * Render email query parameters
 */
export interface RenderEmailParams {
  as_submitted?: boolean;
  tracking?: boolean;
}
