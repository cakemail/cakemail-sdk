using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record NewTotpmfaResponse
{
    /// <summary>
    /// MFA method id
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// MFA type
    /// </summary>
    [JsonPropertyName("type")]
    public string? Type { get; set; }

    /// <summary>
    /// MFA method description
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    /// <summary>
    /// A base64 encoded inline image of a QR code
    /// </summary>
    [JsonPropertyName("qr_code")]
    public required string QrCode { get; set; }

    /// <summary>
    /// A secret key
    /// </summary>
    [JsonPropertyName("secret")]
    public required string Secret { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
