using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListLogsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of contact list log entries
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<ListLogResponse> Data { get; set; } = new List<ListLogResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
