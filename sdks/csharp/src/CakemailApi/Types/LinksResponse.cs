using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record LinksResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of links
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<LinkFullResponse> Data { get; set; } = new List<LinkFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
