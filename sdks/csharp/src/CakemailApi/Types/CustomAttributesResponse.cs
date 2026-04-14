using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CustomAttributesResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of custom attributes
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<CustomAttributeFullResponse> Data { get; set; } =
        new List<CustomAttributeFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
