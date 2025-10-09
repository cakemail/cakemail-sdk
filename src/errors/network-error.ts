import { CakemailError } from './base';

/**
 * Network errors (timeouts, connection failures, etc.)
 */
export class CakemailNetworkError extends CakemailError {
  constructor(message: string, cause?: Error) {
    super(message, cause);
    this.name = 'CakemailNetworkError';
  }
}
