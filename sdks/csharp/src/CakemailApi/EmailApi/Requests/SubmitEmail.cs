using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record SubmitEmail
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Sender name and email address
    /// </summary>
    public required SenderAndName Sender { get; set; }

    /// <summary>
    /// Email content (subject, HTML, text, or template)
    /// </summary>
    public required EmailApiEmailContent Content { get; set; }

    /// <summary>
    /// Recipient's email address
    /// </summary>
    public string? Email { get; set; }

    /// <summary>
    /// List ID
    /// </summary>
    public int? ListId { get; set; }

    /// <summary>
    /// Contact ID.
    /// </summary>
    public int? ContactId { get; set; }

    /// <summary>
    /// List of tags to apply to the email
    /// </summary>
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Tracking options for opens and clicks
    /// </summary>
    public EmailTracking? Tracking { get; set; }

    /// <summary>
    /// Custom mail headers
    /// </summary>
    public IEnumerable<AdditionalEmailHeader>? AdditionalHeaders { get; set; }

    /// <summary>
    /// If set to true, the email will not be added to the list management system. This is only available to accounts with dedicated IPs.
    /// </summary>
    public bool? WithoutListManagement { get; set; }

    /// <summary>
    /// One or more file attachments
    /// </summary>
    public OneOf<EmailAttachment, IEnumerable<EmailAttachment>>? EmailAttachment { get; set; }

    public object? Attachment { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
