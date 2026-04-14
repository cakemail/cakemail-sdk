using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountFullResponse
{
    /// <summary>
    /// Unique account identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Hierarchical path showing account parentage (e.g. "1-2-3")
    /// </summary>
    [JsonPropertyName("lineage")]
    public required string Lineage { get; set; }

    /// <summary>
    /// Account status
    /// </summary>
    [JsonPropertyName("status")]
    public required AccountStatus Status { get; set; }

    /// <summary>
    /// Account display name
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// Mailing address (required for CAN-SPAM compliance)
    /// </summary>
    [JsonPropertyName("address")]
    public required AddressResponse Address { get; set; }

    /// <summary>
    /// Owner user of this account
    /// </summary>
    [JsonPropertyName("account_owner")]
    public required AccountOwnerResponse AccountOwner { get; set; }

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
    /// Website URL
    /// </summary>
    [JsonPropertyName("website")]
    public string? Website { get; set; }

    /// <summary>
    /// Account logo URL
    /// </summary>
    [JsonPropertyName("logo")]
    public required string Logo { get; set; }

    /// <summary>
    /// Plan limits and feature flags
    /// </summary>
    [JsonPropertyName("usage_limits")]
    public required UsageLimitsResponse UsageLimits { get; set; }

    /// <summary>
    /// Last activity timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("last_activity_on")]
    public required int LastActivityOn { get; set; }

    /// <summary>
    /// Account creation timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    /// <summary>
    /// Whether this account has partner privileges
    /// </summary>
    [JsonPropertyName("partner")]
    public required bool Partner { get; set; }

    /// <summary>
    /// Whether this account has been converted to an organization
    /// </summary>
    [JsonPropertyName("organization")]
    public required bool Organization { get; set; }

    /// <summary>
    /// Stripe customer ID for billing
    /// </summary>
    [JsonPropertyName("stripe_customer_id")]
    public string? StripeCustomerId { get; set; }

    /// <summary>
    /// Account-level feature overrides
    /// </summary>
    [JsonPropertyName("overrides")]
    public required AccountOverrides Overrides { get; set; }

    /// <summary>
    /// Custom key-value metadata
    /// </summary>
    [JsonPropertyName("metadata")]
    public object? Metadata { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
