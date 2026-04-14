using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignRevision
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("date")]
    public required string Date { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
