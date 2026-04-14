using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ExportContactsRequest
{
    public string? Description { get; set; }

    public string? Query { get; set; }

    public string? Json { get; set; }

    public int? SegmentId { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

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
