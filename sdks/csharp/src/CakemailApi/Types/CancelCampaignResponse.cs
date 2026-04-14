using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CancelCampaignResponse
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("cancelled")]
    public bool? Cancelled { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
