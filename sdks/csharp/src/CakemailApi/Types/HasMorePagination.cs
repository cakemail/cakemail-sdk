using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record HasMorePagination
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
    /// Whether more items are available
    /// </summary>
    [JsonPropertyName("has_more")]
    public bool? HasMore { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
