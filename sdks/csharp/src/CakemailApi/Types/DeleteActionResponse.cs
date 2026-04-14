using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DeleteActionResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("deleted")]
    public bool? Deleted { get; set; }

    [JsonPropertyName("data")]
    public required ActionResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
