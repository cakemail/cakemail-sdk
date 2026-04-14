using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<ActionSummaryResponse> Data { get; set; } =
        new List<ActionSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
