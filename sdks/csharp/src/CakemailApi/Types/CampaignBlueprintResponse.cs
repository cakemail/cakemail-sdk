using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignBlueprintResponse
{
    /// <summary>
    /// Template details
    /// </summary>
    [JsonPropertyName("data")]
    public required TemplateFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
