using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record WorkflowBlueprint
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("name")]
    public required string Name { get; set; }

    [JsonPropertyName("description")]
    public string? Description { get; set; }

    [JsonPropertyName("goal")]
    public required string Goal { get; set; }

    [JsonPropertyName("trigger")]
    public WorkflowTrigger? Trigger { get; set; }

    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    [JsonPropertyName("updated_on")]
    public int? UpdatedOn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
