using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListLogsExportsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of list log exports
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<ListLogsExportFullResponse> Data { get; set; } =
        new List<ListLogsExportFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
