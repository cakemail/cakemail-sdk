/**
 * Base error class for all Cakemail SDK errors
 */
export class CakemailError extends Error {
  constructor(
    message: string,
    public readonly cause?: Error
  ) {
    super(message);
    this.name = 'CakemailError';
    Error.captureStackTrace(this, this.constructor);
  }
}
