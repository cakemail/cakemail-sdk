using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignBlueprintId
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
