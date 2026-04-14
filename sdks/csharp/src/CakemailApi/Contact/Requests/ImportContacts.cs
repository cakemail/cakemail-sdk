using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ImportContacts
{
    public DoubleOptIn? SendDoubleOptIn { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Status to assign to imported contacts
    /// </summary>
    public ContactStatus? ImportTo { get; set; }

    /// <summary>
    /// Include detailed contact information in the response. When false, returns only ID and email.
    /// </summary>
    public bool? ContactDetails { get; set; }

    /// <summary>
    /// List of contacts to import
    /// </summary>
    public IEnumerable<ImportContactData> Contacts { get; set; } = new List<ImportContactData>();

    /// <summary>
    /// Resubscribe previously unsubscribed contacts
    /// </summary>
    public bool? Resubscribe { get; set; }

    /// <summary>
    /// Tags are removed if omitted.
    /// </summary>
    public bool? RemoveTags { get; set; }

    /// <summary>
    /// Interests are removed if omitted.
    /// </summary>
    public bool? RemoveInterests { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
