using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignFullResponse
{
    /// <summary>
    /// Unique campaign identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Campaign name
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// Target audience (list and optional segment)
    /// </summary>
    [JsonPropertyName("audience")]
    public AudienceResponse? Audience { get; set; }

    /// <summary>
    /// Campaign type
    /// </summary>
    [JsonPropertyName("type")]
    public CampaignType? Type { get; set; }

    /// <summary>
    /// Open and click tracking settings
    /// </summary>
    [JsonPropertyName("tracking")]
    public TrackingResponse? Tracking { get; set; }

    /// <summary>
    /// Creation timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    /// <summary>
    /// Scheduled delivery timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("scheduled_for")]
    public int? ScheduledFor { get; set; }

    /// <summary>
    /// When the campaign was scheduled (Unix epoch)
    /// </summary>
    [JsonPropertyName("scheduled_on")]
    public int? ScheduledOn { get; set; }

    /// <summary>
    /// When delivery completed (Unix epoch)
    /// </summary>
    [JsonPropertyName("delivery_finished_on")]
    public int? DeliveryFinishedOn { get; set; }

    /// <summary>
    /// Sender name and email
    /// </summary>
    [JsonPropertyName("sender")]
    public ListSenderResponse? Sender { get; set; }

    /// <summary>
    /// Reply-to email address
    /// </summary>
    [JsonPropertyName("reply_to_email")]
    public string? ReplyToEmail { get; set; }

    /// <summary>
    /// Email content (subject, HTML, text)
    /// </summary>
    [JsonPropertyName("content")]
    public CampaignContentResponse? Content { get; set; }

    /// <summary>
    /// Next step needed before scheduling
    /// </summary>
    [JsonPropertyName("next_building_step")]
    public string? NextBuildingStep { get; set; }

    /// <summary>
    /// Campaign lifecycle status
    /// </summary>
    [JsonPropertyName("status")]
    public CampaignStatus? Status { get; set; }

    /// <summary>
    /// Whether the campaign is suspended/paused
    /// </summary>
    [JsonPropertyName("suspended")]
    public bool? Suspended { get; set; }

    /// <summary>
    /// Whether the campaign is over the limits of your plan
    /// </summary>
    [JsonPropertyName("over_limit")]
    public bool? OverLimit { get; set; }

    /// <summary>
    /// Whether the campaign is under review and on hold
    /// </summary>
    [JsonPropertyName("under_review")]
    public bool? UnderReview { get; set; }

    /// <summary>
    /// URL to the click heatmap visualization
    /// </summary>
    [JsonPropertyName("heatmap_link")]
    public string? HeatmapLink { get; set; }

    /// <summary>
    /// URL to view the campaign in a browser
    /// </summary>
    [JsonPropertyName("web_email_link")]
    public string? WebEmailLink { get; set; }

    /// <summary>
    /// URL to the campaign thumbnail image
    /// </summary>
    [JsonPropertyName("thumbnail_url")]
    public string? ThumbnailUrl { get; set; }

    /// <summary>
    /// Last update timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("updated_on")]
    public int? UpdatedOn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
