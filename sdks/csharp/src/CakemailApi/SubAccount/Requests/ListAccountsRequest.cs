using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListAccountsRequest
{
    public int? PartnerAccountId { get; set; }

    public bool? Recursive { get; set; }

    public int? Page { get; set; }

    public int? PerPage { get; set; }

    /// <summary>
    /// Include count in the response
    /// </summary>
    public bool? WithCount { get; set; }

    /// <summary>
    /// Sort term and direction, using syntax `[-|+]term`.
    ///
    /// Valid terms:
    ///   - `name`
    ///   - `created_on`
    /// </summary>
    public string? Sort { get; set; }

    /// <summary>
    /// Valid Terms:
    ///   - `name`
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
