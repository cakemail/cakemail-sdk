using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record UnifiedFormsResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of forms
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<OneOf<FormFullResponse, SummaryEnhancedFormResponse>> Data { get; set; } =
        new List<OneOf<FormFullResponse, SummaryEnhancedFormResponse>>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
