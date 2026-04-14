using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountStatResponse
{
    /// <summary>
    /// Total active contacts in the account
    /// </summary>
    [JsonPropertyName("active_contacts")]
    public required int ActiveContacts { get; set; }

    /// <summary>
    /// Total emails sent across all channels
    /// </summary>
    [JsonPropertyName("sent_emails")]
    public required int SentEmails { get; set; }

    /// <summary>
    /// Emails sent via campaigns
    /// </summary>
    [JsonPropertyName("sent_campaign_emails")]
    public required int SentCampaignEmails { get; set; }

    /// <summary>
    /// Emails sent via automations
    /// </summary>
    [JsonPropertyName("sent_action_emails")]
    public required int SentActionEmails { get; set; }

    /// <summary>
    /// Emails sent via transactional email
    /// </summary>
    [JsonPropertyName("sent_email_emails")]
    public required int SentEmailEmails { get; set; }

    /// <summary>
    /// Overall open rate percentage
    /// </summary>
    [JsonPropertyName("open_rate")]
    public required double OpenRate { get; set; }

    /// <summary>
    /// Overall bounce rate percentage
    /// </summary>
    [JsonPropertyName("bounce_rate")]
    public required double BounceRate { get; set; }

    /// <summary>
    /// Overall click rate percentage
    /// </summary>
    [JsonPropertyName("click_rate")]
    public required double ClickRate { get; set; }

    /// <summary>
    /// Overall spam complaint rate percentage
    /// </summary>
    [JsonPropertyName("spam_rate")]
    public required double SpamRate { get; set; }

    /// <summary>
    /// Overall unsubscribe rate percentage
    /// </summary>
    [JsonPropertyName("unsubscribe_rate")]
    public required double UnsubscribeRate { get; set; }

    /// <summary>
    /// Email quota usage percentage
    /// </summary>
    [JsonPropertyName("emails_usage")]
    public required double EmailsUsage { get; set; }

    /// <summary>
    /// Contact quota usage percentage
    /// </summary>
    [JsonPropertyName("contacts_usage")]
    public required double ContactsUsage { get; set; }

    /// <summary>
    /// Total hard bounces
    /// </summary>
    [JsonPropertyName("bounces_hard")]
    public required int BouncesHard { get; set; }

    /// <summary>
    /// Hard bounce rate percentage
    /// </summary>
    [JsonPropertyName("bounce_hard_rate")]
    public required double BounceHardRate { get; set; }

    /// <summary>
    /// Total spam complaints
    /// </summary>
    [JsonPropertyName("spams")]
    public required int Spams { get; set; }

    /// <summary>
    /// Number of contact lists in the account
    /// </summary>
    [JsonPropertyName("current_lists")]
    public required int CurrentLists { get; set; }

    /// <summary>
    /// Email API statistics
    /// </summary>
    [JsonPropertyName("email_api")]
    public EmailApiStatResponse? EmailApi { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
