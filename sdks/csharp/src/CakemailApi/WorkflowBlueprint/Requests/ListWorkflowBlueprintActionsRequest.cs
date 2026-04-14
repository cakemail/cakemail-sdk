using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListWorkflowBlueprintActionsRequest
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
    ///   - `created_on`
    /// </summary>
    public string? Sort { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
