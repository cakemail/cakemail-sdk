using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateAccount
{
    public int? PartnerAccountId { get; set; }

    public bool? SkipVerification { get; set; }

    /// <summary>
    /// Account display name
    /// </summary>
    public required string Name { get; set; }

    /// <summary>
    /// Mailing address of the account
    /// </summary>
    public Address? Address { get; set; }

    /// <summary>
    /// User to set as account owner
    /// </summary>
    public AccountOwnerUser? AccountOwner { get; set; }

    /// <summary>
    /// Fax number
    /// </summary>
    public string? Fax { get; set; }

    /// <summary>
    /// Phone number
    /// </summary>
    public string? Phone { get; set; }

    /// <summary>
    /// Account website URL
    /// </summary>
    public string? Website { get; set; }

    /// <summary>
    /// Account usage limits and feature flags
    /// </summary>
    public UsageLimits? UsageLimits { get; set; }

    /// <summary>
    /// Custom domain configuration
    /// </summary>
    public Domains? Domains { get; set; }

    /// <summary>
    /// Whether this is a trial account
    /// </summary>
    public bool? Trial { get; set; }

    /// <summary>
    /// Whether this is a partner account
    /// </summary>
    public bool? Partner { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
