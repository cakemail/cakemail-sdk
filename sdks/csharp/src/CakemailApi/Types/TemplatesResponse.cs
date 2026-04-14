using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TemplatesResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of templates
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<TemplateSummaryResponse> Data { get; set; } =
        new List<TemplateSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
