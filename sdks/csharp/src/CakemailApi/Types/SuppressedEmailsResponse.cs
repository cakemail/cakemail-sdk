using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SuppressedEmailsResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of suppressed emails
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<SuppressedEmailResponse> Data { get; set; } =
        new List<SuppressedEmailResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
