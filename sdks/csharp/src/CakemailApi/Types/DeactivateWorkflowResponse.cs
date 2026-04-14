using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DeactivateWorkflowResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("deactivated")]
    public bool? Deactivated { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
