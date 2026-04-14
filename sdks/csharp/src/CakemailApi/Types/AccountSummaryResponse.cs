using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountSummaryResponse
{
    /// <summary>
    /// Unique account identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Hierarchical path showing account parentage
    /// </summary>
    [JsonPropertyName("lineage")]
    public required string Lineage { get; set; }

    /// <summary>
    /// Account status
    /// </summary>
    [JsonPropertyName("status")]
    public required AccountStatus Status { get; set; }

    /// <summary>
    /// Whether this account has partner privileges
    /// </summary>
    [JsonPropertyName("partner")]
    public required bool Partner { get; set; }

    /// <summary>
    /// Account display name
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// Owner user of this account
    /// </summary>
    [JsonPropertyName("account_owner")]
    public required AccountOwnerResponse AccountOwner { get; set; }

    /// <summary>
    /// Plan limits and feature flags
    /// </summary>
    [JsonPropertyName("usage_limits")]
    public required UsageLimitsResponse UsageLimits { get; set; }

    /// <summary>
    /// Account creation timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    /// <summary>
    /// Stripe customer ID for billing
    /// </summary>
    [JsonPropertyName("stripe_customer_id")]
    public string? StripeCustomerId { get; set; }

    /// <summary>
    /// Account expiration timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("expires_on")]
    public int? ExpiresOn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
