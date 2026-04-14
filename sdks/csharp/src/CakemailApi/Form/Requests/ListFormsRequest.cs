using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListFormsRequest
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
    /// Sort term and direction, using syntax `[-|+]term`.
    ///
    /// Valid terms:
    ///   - `name`
    ///   - `language`
    ///   - `created_on`
    ///   - `last_updated_on`
    ///   - `list_id`
    ///   - `status`
    ///   - `enabled`
    ///   - `updated_on`
    ///   - `published_on`
    ///   - `branding`
    /// </summary>
    public string? Sort { get; set; }

    /// <summary>
    /// Valid Terms:
    ///   - `name`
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
