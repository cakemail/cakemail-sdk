using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailApiLogsResponse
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
    /// List of Email API log entries
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<EmailApiLogResponse> Data { get; set; } = new List<EmailApiLogResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
