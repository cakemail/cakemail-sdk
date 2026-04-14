using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchAccount
{
    /// <summary>
    /// Mailing address of the account
    /// </summary>
    [JsonPropertyName("address")]
    public Address? Address { get; set; }

    /// <summary>
    /// Account display name
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// User to set as account owner
    /// </summary>
    [JsonPropertyName("account_owner")]
    public AccountOwner? AccountOwner { get; set; }

    /// <summary>
    /// Fax number
    /// </summary>
    [JsonPropertyName("fax")]
    public string? Fax { get; set; }

    /// <summary>
    /// Phone number
    /// </summary>
    [JsonPropertyName("phone")]
    public string? Phone { get; set; }

    /// <summary>
    /// Custom domain configuration
    /// </summary>
    [JsonPropertyName("domains")]
    public Domains? Domains { get; set; }

    /// <summary>
    /// Account website URL
    /// </summary>
    [JsonPropertyName("website")]
    public string? Website { get; set; }

    /// <summary>
    /// Account usage limits and feature flags
    /// </summary>
    [JsonPropertyName("usage_limits")]
    public UsageLimits? UsageLimits { get; set; }

    /// <summary>
    /// Whether this is a trial account
    /// </summary>
    [JsonPropertyName("trial")]
    public bool? Trial { get; set; }

    /// <summary>
    /// Whether this is a partner account
    /// </summary>
    [JsonPropertyName("partner")]
    public bool? Partner { get; set; }

    /// <summary>
    /// Arbitrary metadata for the account
    /// </summary>
    [JsonPropertyName("metadata")]
    public object? Metadata { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
