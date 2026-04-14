using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record WorkflowResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("name")]
    public string? Name { get; set; }

    [JsonPropertyName("description")]
    public string? Description { get; set; }

    [JsonPropertyName("goal")]
    public string? Goal { get; set; }

    [JsonPropertyName("status")]
    public WorkflowStatus? Status { get; set; }

    [JsonPropertyName("trigger")]
    public WorkflowTrigger? Trigger { get; set; }

    [JsonPropertyName("audience")]
    public WorkflowAudience? Audience { get; set; }

    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    [JsonPropertyName("updated_on")]
    public int? UpdatedOn { get; set; }

    [JsonPropertyName("activated_on")]
    public int? ActivatedOn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
