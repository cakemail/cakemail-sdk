using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RenderCampaignRequest
{
    public int? ContactId { get; set; }

    public int? AccountId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
