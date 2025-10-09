import { CakemailError } from './base';

/**
 * Client-side validation errors
 */
export class CakemailValidationError extends CakemailError {
  constructor(
    message: string,
    public readonly field?: string,
    public readonly value?: any
  ) {
    super(message);
    this.name = 'CakemailValidationError';
  }
}
