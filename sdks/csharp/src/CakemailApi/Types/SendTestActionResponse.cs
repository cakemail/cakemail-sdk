using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendTestActionResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("sent")]
    public bool? Sent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
