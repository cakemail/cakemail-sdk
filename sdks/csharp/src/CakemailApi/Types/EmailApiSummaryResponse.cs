using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailApiSummaryResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required HasMorePagination Pagination { get; set; }

    /// <summary>
    /// Applied filter parameters
    /// </summary>
    [JsonPropertyName("parameters")]
    public required FilterParameters Parameters { get; set; }

    /// <summary>
    /// List of email summaries
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<EmailApiSummaryItem> Data { get; set; } = new List<EmailApiSummaryItem>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
