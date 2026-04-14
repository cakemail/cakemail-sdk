using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListWorkflowBlueprintsRequest
{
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
    ///   - `description`
    ///   - `goal`
    ///   - `created_on`
    ///   - `updated_on`
    /// </summary>
    public string? Sort { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
