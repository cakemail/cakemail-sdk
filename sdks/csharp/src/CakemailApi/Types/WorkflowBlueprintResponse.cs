using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record WorkflowBlueprintResponse
{
    [JsonPropertyName("data")]
    public required WorkflowBlueprint Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
