import { CakemailError } from './base';

/**
 * Authentication-specific errors
 */
export class CakemailAuthError extends CakemailError {
  constructor(message: string, cause?: Error) {
    super(message, cause);
    this.name = 'CakemailAuthError';
  }
}

/**
 * Multi-factor authentication required error
 */
export class CakemailMFARequiredError extends CakemailAuthError {
  constructor(public readonly challenge: string) {
    super(
      'Multi-factor authentication is required for this account. ' +
        'MFA is not currently supported by the n8n integration. ' +
        'Please use a service account without MFA enabled.'
    );
    this.name = 'CakemailMFARequiredError';
  }
}
