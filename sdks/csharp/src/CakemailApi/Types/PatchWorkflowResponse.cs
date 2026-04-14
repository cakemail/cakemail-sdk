using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchWorkflowResponse
{
    [JsonPropertyName("data")]
    public required WorkflowResponse Data { get; set; }

    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("patched")]
    public bool? Patched { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
