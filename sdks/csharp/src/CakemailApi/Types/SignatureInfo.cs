using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SignatureInfo
{
    /// <summary>
    /// Signing key for webhook verification
    /// </summary>
    [JsonPropertyName("key")]
    public string? Key { get; set; }

    /// <summary>
    /// Hash function used for signing
    /// </summary>
    [JsonPropertyName("hash_function")]
    public required string HashFunction { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
