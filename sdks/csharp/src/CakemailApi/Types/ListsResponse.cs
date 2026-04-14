using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<ListSummaryResponse> Data { get; set; } = new List<ListSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
