using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListContactsOfSegmentRequest
{
    /// <summary>
    /// SQL selection query (only use one of query, fiql and json)
    /// </summary>
    public string? Query { get; set; }

    /// <summary>
    /// JSON selection expression (only use one of query, fiql and json)
    /// </summary>
    public string? Json { get; set; }

    /// <summary>
    /// Cursor pagination
    /// </summary>
    public string? Cursor { get; set; }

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
    ///   - `id`
    ///   - `email`
    ///   - `status`
    ///   - `subscribed_on`
    ///   - `last_bounce_type`
    ///   - `bounces_count`
    /// </summary>
    public string? Sort { get; set; }

    /// <summary>
    /// Valid Terms:
    ///   - `status`
    ///   - `email`
    ///   - `tags`
    ///   - `interests`
    ///
    /// Valid Operators:
    ///   - `==`
    ///
    /// Query separator:
    ///   - `;`
    /// </summary>
    public string? Filter { get; set; }

    public string? Fiql { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
