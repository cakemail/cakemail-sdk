using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListUsersRequest
{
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
    /// Valid Terms:
    ///   - `email`
    ///   - `status`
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
