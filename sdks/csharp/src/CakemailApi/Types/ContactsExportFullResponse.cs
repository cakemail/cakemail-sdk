using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ContactsExportFullResponse
{
    /// <summary>
    /// Unique identifier for the export task
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Current status of the export
    /// </summary>
    [JsonPropertyName("status")]
    public required ContactsExportStatus Status { get; set; }

    /// <summary>
    /// Description of the export
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    /// <summary>
    /// ID of the segment being exported
    /// </summary>
    [JsonPropertyName("segment_id")]
    public int? SegmentId { get; set; }

    /// <summary>
    /// Filter query string
    /// </summary>
    [JsonPropertyName("filter")]
    public string? Filter { get; set; }

    /// <summary>
    /// SQL query used for the export
    /// </summary>
    [JsonPropertyName("query")]
    public string? Query { get; set; }

    /// <summary>
    /// FIQL filter expression
    /// </summary>
    [JsonPropertyName("fiql")]
    public string? Fiql { get; set; }

    /// <summary>
    /// JSON filter object
    /// </summary>
    [JsonPropertyName("json")]
    public object? Json { get; set; }

    /// <summary>
    /// Unix timestamp when the export was created
    /// </summary>
    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    /// <summary>
    /// Unix timestamp when the export expires
    /// </summary>
    [JsonPropertyName("expires_on")]
    public required int ExpiresOn { get; set; }

    /// <summary>
    /// Export progress percentage
    /// </summary>
    [JsonPropertyName("progress")]
    public required double Progress { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
