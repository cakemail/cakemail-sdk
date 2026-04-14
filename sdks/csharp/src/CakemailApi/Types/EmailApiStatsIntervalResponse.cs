using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record EmailApiStatsIntervalResponse
{
    /// <summary>
    /// Start of the interval
    /// </summary>
    [JsonPropertyName("interval_start")]
    public required OneOf<int, DateTime> IntervalStart { get; set; }

    /// <summary>
    /// End of the interval
    /// </summary>
    [JsonPropertyName("interval_end")]
    public required OneOf<int, DateTime> IntervalEnd { get; set; }

    /// <summary>
    /// Number of emails submitted
    /// </summary>
    [JsonPropertyName("submitted")]
    public required int Submitted { get; set; }

    /// <summary>
    /// Number of emails rejected
    /// </summary>
    [JsonPropertyName("rejected")]
    public required int Rejected { get; set; }

    /// <summary>
    /// Number of emails that errored
    /// </summary>
    [JsonPropertyName("error")]
    public required int Error { get; set; }

    /// <summary>
    /// Number of emails queued for delivery
    /// </summary>
    [JsonPropertyName("queued")]
    public required int Queued { get; set; }

    /// <summary>
    /// Number of emails processed
    /// </summary>
    [JsonPropertyName("processed")]
    public required int Processed { get; set; }

    /// <summary>
    /// Number of emails delivered
    /// </summary>
    [JsonPropertyName("delivered")]
    public required int Delivered { get; set; }

    /// <summary>
    /// Number of emails opened at least once
    /// </summary>
    [JsonPropertyName("unique_open")]
    public required int UniqueOpen { get; set; }

    /// <summary>
    /// Number of emails clicked at least once
    /// </summary>
    [JsonPropertyName("unique_click")]
    public required int UniqueClick { get; set; }

    /// <summary>
    /// Total number of email opens
    /// </summary>
    [JsonPropertyName("open")]
    public required int Open { get; set; }

    /// <summary>
    /// Total number of link clicks
    /// </summary>
    [JsonPropertyName("click")]
    public required int Click { get; set; }

    /// <summary>
    /// Total number of bounced emails
    /// </summary>
    [JsonPropertyName("bounce")]
    public required int Bounce { get; set; }

    /// <summary>
    /// Number of hard bounces
    /// </summary>
    [JsonPropertyName("hard_bounce")]
    public required int HardBounce { get; set; }

    /// <summary>
    /// Number of soft bounces
    /// </summary>
    [JsonPropertyName("soft_bounce")]
    public required int SoftBounce { get; set; }

    /// <summary>
    /// Number of spam complaints
    /// </summary>
    [JsonPropertyName("spam")]
    public required int Spam { get; set; }

    /// <summary>
    /// Number of unsubscribes
    /// </summary>
    [JsonPropertyName("unsubscribe")]
    public required int Unsubscribe { get; set; }

    /// <summary>
    /// Number of global unsubscribes
    /// </summary>
    [JsonPropertyName("global_unsubscribe")]
    public required int GlobalUnsubscribe { get; set; }

    /// <summary>
    /// Percentage of unique opens
    /// </summary>
    [JsonPropertyName("unique_open_rate")]
    public required double UniqueOpenRate { get; set; }

    /// <summary>
    /// Percentage of unique clicks
    /// </summary>
    [JsonPropertyName("unique_click_rate")]
    public required double UniqueClickRate { get; set; }

    /// <summary>
    /// Percentage of email opens
    /// </summary>
    [JsonPropertyName("open_rate")]
    public required double OpenRate { get; set; }

    /// <summary>
    /// Percentage of emails clicked
    /// </summary>
    [JsonPropertyName("click_rate")]
    public required double ClickRate { get; set; }

    /// <summary>
    /// Percentage of opened emails clicked
    /// </summary>
    [JsonPropertyName("clickthru_rate")]
    public required double ClickthruRate { get; set; }

    /// <summary>
    /// Percentage of emails delivered
    /// </summary>
    [JsonPropertyName("delivery_rate")]
    public required double DeliveryRate { get; set; }

    /// <summary>
    /// Percentage of emails that errored
    /// </summary>
    [JsonPropertyName("error_rate")]
    public required double ErrorRate { get; set; }

    /// <summary>
    /// Percentage of emails rejected
    /// </summary>
    [JsonPropertyName("reject_rate")]
    public required double RejectRate { get; set; }

    /// <summary>
    /// Percentage of emails that bounced
    /// </summary>
    [JsonPropertyName("bounce_rate")]
    public required double BounceRate { get; set; }

    /// <summary>
    /// Percentage of global unsubscribes
    /// </summary>
    [JsonPropertyName("global_unsubscribe_rate")]
    public required double GlobalUnsubscribeRate { get; set; }

    /// <summary>
    /// Percentage of unsubscribes
    /// </summary>
    [JsonPropertyName("unsubscribe_rate")]
    public required double UnsubscribeRate { get; set; }

    /// <summary>
    /// Percentage of spam complaints
    /// </summary>
    [JsonPropertyName("spam_rate")]
    public required double SpamRate { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
