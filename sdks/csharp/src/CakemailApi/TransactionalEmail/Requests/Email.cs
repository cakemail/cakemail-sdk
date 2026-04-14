using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record Email
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Recipient's email address
    /// </summary>
    public required string Email { get; set; }

    /// <summary>
    /// Allows the grouping multiple transactional emails for analytics
    /// </summary>
    public int? GroupId { get; set; }

    /// <summary>
    /// Tracking options for opens and clicks
    /// </summary>
    public EmailTracking? Tracking { get; set; }

    /// <summary>
    /// Sender name and email address
    /// </summary>
    public required SenderAndName Sender { get; set; }

    /// <summary>
    /// Custom mail headers
    /// </summary>
    public IEnumerable<AdditionalEmailHeader>? AdditionalHeaders { get; set; }

    /// <summary>
    /// One or more file attachments
    /// </summary>
    public OneOf<EmailAttachment, IEnumerable<EmailAttachment>>? Attachment { get; set; }

    /// <summary>
    /// Email content (subject, HTML, text, or template)
    /// </summary>
    public required EmailContent Content { get; set; }

    /// <summary>
    /// Queue ID
    /// </summary>
    public int? Queue { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
