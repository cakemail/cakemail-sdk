using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Contact
{
    public DoubleOptIn? SendDoubleOptIn { get; set; }

    public bool? Resubscribe { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Contact's email address
    /// </summary>
    public required string Email { get; set; }

    /// <summary>
    /// Custom attributes to set on the contact
    /// </summary>
    public IEnumerable<CustomAttribute>? CustomAttributes { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
