using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListSuppressedEmailsExportsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of suppressed emails exports
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<SuppressedEmailsExportResponse> Data { get; set; } =
        new List<SuppressedEmailsExportResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
