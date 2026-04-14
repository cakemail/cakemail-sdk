using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetEmailsStatsRequest
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Start time for the report.
    /// </summary>
    public required int StartTime { get; set; }

    /// <summary>
    /// End time for the report.
    /// </summary>
    public required int EndTime { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
