using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListMfaResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of MFA methods
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<MfaResponse> Data { get; set; } = new List<MfaResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
