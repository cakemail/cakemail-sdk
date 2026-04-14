using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record CreateTransactionalEmailTemplate
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public required string Name { get; set; }

    public required Sender Sender { get; set; }

    public string? ReplyTo { get; set; }

    public IEnumerable<string>? Cc { get; set; }

    public required OneOf<
        UpdateTransactionalEmailTemplateTemplateContent,
        UpdateTransactionalEmailFromTemplate
    > Content { get; set; }

    public TransactionalEmailTemplateTracking? Tracking { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
