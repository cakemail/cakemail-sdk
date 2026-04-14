using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Pagination
{
    /// <summary>
    /// Current page number
    /// </summary>
    [JsonPropertyName("page")]
    public int? Page { get; set; }

    /// <summary>
    /// Number of items per page
    /// </summary>
    [JsonPropertyName("per_page")]
    public int? PerPage { get; set; }

    /// <summary>
    /// Total number of items
    /// </summary>
    [JsonPropertyName("count")]
    public int? Count { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
