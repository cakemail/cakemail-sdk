using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ScheduleCampaignResponse
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("scheduled")]
    public bool? Scheduled { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
