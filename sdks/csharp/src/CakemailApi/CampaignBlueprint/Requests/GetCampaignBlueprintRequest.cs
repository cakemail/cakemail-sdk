using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetCampaignBlueprintRequest
{
    public int? AccountId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
