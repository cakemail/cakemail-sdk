using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Segment
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// SQL-like expression (use one of query, fiql and json)
    /// </summary>
    public string? Query { get; set; }

    /// <summary>
    /// FIQL expression (use one of query, fiql and json)
    /// </summary>
    public string? Fiql { get; set; }

    /// <summary>
    /// JSON expression (use one of query, fiql and json)
    /// </summary>
    public object? Json { get; set; }

    public required string Name { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
