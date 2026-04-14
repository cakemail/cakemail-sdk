using System;

#nullable enable

namespace CakemailApi;

/// <summary>
/// Base exception class for all exceptions thrown by the SDK.
/// </summary>
public class CakemailApiException(string message, Exception? innerException = null)
    : Exception(message, innerException) { }
