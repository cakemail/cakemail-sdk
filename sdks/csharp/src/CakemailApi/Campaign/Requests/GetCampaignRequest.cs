using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetCampaignRequest
{
    public int? RevisionId { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
