using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignsReportsExportResponse
{
    /// <summary>
    /// Task id
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Task status
    /// </summary>
    [JsonPropertyName("status")]
    public required TaskStatus Status { get; set; }

    /// <summary>
    /// Creation date (Unix time)
    /// </summary>
    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    /// <summary>
    /// Expiration date (Unix time)
    /// </summary>
    [JsonPropertyName("expires_on")]
    public required int ExpiresOn { get; set; }

    /// <summary>
    /// Task progress percentage
    /// </summary>
    [JsonPropertyName("progress")]
    public int? Progress { get; set; }

    /// <summary>
    /// User who requested the task
    /// </summary>
    [JsonPropertyName("requested_by")]
    public required RequestedByUser RequestedBy { get; set; }

    /// <summary>
    /// Task type
    /// </summary>
    [JsonPropertyName("type")]
    public TaskType? Type { get; set; }

    /// <summary>
    /// Task description
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    /// <summary>
    /// Task parameters
    /// </summary>
    [JsonPropertyName("payload")]
    public object Payload { get; set; } = new Dictionary<string, object?>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
