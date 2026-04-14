using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchCampaign
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Name of the campaign
    /// </summary>
    public string? Name { get; set; }

    /// <summary>
    /// Target audience for the campaign
    /// </summary>
    public Audience? Audience { get; set; }

    /// <summary>
    /// Tracking settings for the campaign
    /// </summary>
    public PatchTracking? Tracking { get; set; }

    /// <summary>
    /// Sender email and name for the campaign
    /// </summary>
    public SenderAndName? Sender { get; set; }

    /// <summary>
    /// Specify a different reply-to email address than the sender
    /// </summary>
    public string? ReplyToEmail { get; set; }

    /// <summary>
    /// Email content of the campaign
    /// </summary>
    public PatchCampaignContent? Content { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
