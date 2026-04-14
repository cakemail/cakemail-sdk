using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UserSummaryResponse
{
    /// <summary>
    /// Unique user identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// User email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// User status: active, suspended, or pending
    /// </summary>
    [JsonPropertyName("status")]
    public string? Status { get; set; }

    /// <summary>
    /// First name
    /// </summary>
    [JsonPropertyName("first_name")]
    public string? FirstName { get; set; }

    /// <summary>
    /// Last name
    /// </summary>
    [JsonPropertyName("last_name")]
    public string? LastName { get; set; }

    /// <summary>
    /// Last login or activity timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("last_activity_on")]
    public int? LastActivityOn { get; set; }

    /// <summary>
    /// Account creation timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    /// <summary>
    /// Expiration timestamp for pending users (Unix epoch)
    /// </summary>
    [JsonPropertyName("expires_on")]
    public int? ExpiresOn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
