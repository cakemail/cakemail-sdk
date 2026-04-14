using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListTemplatesRequest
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
    ///   - `tag`
    ///   - `not_tag`
    ///   - `name`
    ///   - `is_owner`
    ///   - `is_not_owner`
    ///
    /// Valid Operators:
    ///   - `==`
    ///
    /// Query separator:
    ///   - `;`
    /// </summary>
    public string? Filter { get; set; }

    /// <summary>
    /// Sort term and direction, using syntax `[-|+]term`.
    ///
    /// Valid terms:
    ///   - `id`
    ///   - `created_on`
    ///   - `updated_on`
    ///   - `name`
    /// </summary>
    public string? Sort { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
