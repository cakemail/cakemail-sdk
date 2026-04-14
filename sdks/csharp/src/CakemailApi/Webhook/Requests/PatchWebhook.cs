using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchWebhook
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public string? Url { get; set; }

    public int? RateLimit { get; set; }

    public RateLimitPeriod? RateLimitPeriod { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
