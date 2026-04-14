using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignLogExportFullResponse
{
    /// <summary>
    /// Export task id
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Campaign id
    /// </summary>
    [JsonPropertyName("campaign_id")]
    public required int CampaignId { get; set; }

    /// <summary>
    /// Export status
    /// </summary>
    [JsonPropertyName("status")]
    public required CampaignLogExportStatus Status { get; set; }

    /// <summary>
    /// Export description
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    /// <summary>
    /// User who requested the export
    /// </summary>
    [JsonPropertyName("requested_by")]
    public required CampaignLogExportRequestedBy RequestedBy { get; set; }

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
    /// Export progress percentage
    /// </summary>
    [JsonPropertyName("progress")]
    public required double Progress { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
