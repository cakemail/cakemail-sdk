using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record WorkflowBlueprintsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<WorkflowBlueprint> Data { get; set; } = new List<WorkflowBlueprint>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
