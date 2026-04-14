using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UserFullResponse
{
    /// <summary>
    /// Unique user identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// User email address, used as the login username
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// User status: active, suspended, or pending
    /// </summary>
    [JsonPropertyName("status")]
    public required string Status { get; set; }

    /// <summary>
    /// Account creation timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    /// <summary>
    /// Last login or activity timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("last_activity_on")]
    public int? LastActivityOn { get; set; }

    /// <summary>
    /// Expiration timestamp for pending users (Unix epoch)
    /// </summary>
    [JsonPropertyName("expires_on")]
    public int? ExpiresOn { get; set; }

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
    /// Job title
    /// </summary>
    [JsonPropertyName("title")]
    public string? Title { get; set; }

    /// <summary>
    /// Preferred language (e.g. en_US, fr_FR)
    /// </summary>
    [JsonPropertyName("language")]
    public Languages? Language { get; set; }

    /// <summary>
    /// IANA timezone (e.g. America/Montreal)
    /// </summary>
    [JsonPropertyName("timezone")]
    public string? Timezone { get; set; }

    /// <summary>
    /// Office phone number
    /// </summary>
    [JsonPropertyName("office_phone")]
    public string? OfficePhone { get; set; }

    /// <summary>
    /// Mobile phone number
    /// </summary>
    [JsonPropertyName("mobile_phone")]
    public string? MobilePhone { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
