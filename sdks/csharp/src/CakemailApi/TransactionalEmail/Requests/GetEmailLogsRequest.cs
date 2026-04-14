using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetEmailLogsRequest
{
    public required LogType LogType { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public int? Page { get; set; }

    public int? PerPage { get; set; }

    /// <summary>
    /// Include count in the response
    /// </summary>
    public bool? WithCount { get; set; }

    /// <summary>
    /// Start time for the report.
    /// </summary>
    public int? StartTime { get; set; }

    /// <summary>
    /// End time for the report.
    /// </summary>
    public int? EndTime { get; set; }

    /// <summary>
    /// Valid Terms:
    ///   - `group_id`
    ///   - `email`
    ///   - `email_id`
    ///
    /// Valid Operators:
    ///   - `==`
    ///
    /// Query separator:
    ///   - `;`
    /// </summary>
    public string? Filter { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
