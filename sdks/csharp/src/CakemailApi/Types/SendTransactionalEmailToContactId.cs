using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendTransactionalEmailToContactId
{
    [JsonPropertyName("sender")]
    public SenderAndName? Sender { get; set; }

    /// <summary>
    /// List of temporary custom attributes, overriding the contact's custom attributes. Note: the custom attributes will not be saved to the contact's profile.
    /// </summary>
    [JsonPropertyName("custom_attributes")]
    public IEnumerable<CustomAttribute>? CustomAttributes { get; set; }

    [JsonPropertyName("attachments")]
    public IEnumerable<EmailAttachment>? Attachments { get; set; }

    [JsonPropertyName("resubscribe")]
    public bool? Resubscribe { get; set; }

    /// <summary>
    /// Queue ID
    /// </summary>
    [JsonPropertyName("queue")]
    public int? Queue { get; set; }

    [JsonPropertyName("contact_id")]
    public required int ContactId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
