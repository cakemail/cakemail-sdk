using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionLogsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<ActionLogResponse> Data { get; set; } = new List<ActionLogResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
