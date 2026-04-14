using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DkimKeyFullResponse
{
    /// <summary>
    /// Unique identifier for the DKIM key
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Current status of the DKIM key
    /// </summary>
    [JsonPropertyName("status")]
    public string? Status { get; set; }

    /// <summary>
    /// DNS selector for the DKIM key
    /// </summary>
    [JsonPropertyName("selector")]
    public required string Selector { get; set; }

    /// <summary>
    /// Domain associated with the DKIM key
    /// </summary>
    [JsonPropertyName("domain")]
    public required string Domain { get; set; }

    /// <summary>
    /// Public key value for DNS record
    /// </summary>
    [JsonPropertyName("public_key")]
    public required string PublicKey { get; set; }

    /// <summary>
    /// Whether this is the account default DKIM key
    /// </summary>
    [JsonPropertyName("account_default")]
    public required bool AccountDefault { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
