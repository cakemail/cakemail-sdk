using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RescheduleCampaignRequest
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public required ScheduleCampaign Body { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
