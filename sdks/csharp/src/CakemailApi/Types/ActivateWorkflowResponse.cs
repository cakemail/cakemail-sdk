using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActivateWorkflowResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("activated")]
    public bool? Activated { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
