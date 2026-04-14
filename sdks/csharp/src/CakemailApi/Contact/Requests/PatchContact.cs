using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchContact
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Contact's email address
    /// </summary>
    public string? Email { get; set; }

    /// <summary>
    /// Custom attributes to set on the contact
    /// </summary>
    public IEnumerable<CustomAttribute>? CustomAttributes { get; set; }

    /// <summary>
    /// Interests to assign to the contact
    /// </summary>
    public IEnumerable<string>? Interests { get; set; }

    /// <summary>
    /// Tags to assign to the contact
    /// </summary>
    public IEnumerable<string>? Tags { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
