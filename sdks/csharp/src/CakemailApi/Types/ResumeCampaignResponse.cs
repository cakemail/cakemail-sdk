using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResumeCampaignResponse
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("resumed")]
    public bool? Resumed { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
