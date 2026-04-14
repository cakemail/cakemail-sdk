using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignLogsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required PaginationWithCursor Pagination { get; set; }

    /// <summary>
    /// List of campaign log entries
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<CampaignLogResponse> Data { get; set; } = new List<CampaignLogResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
