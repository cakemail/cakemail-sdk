using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountOwnerUser
{
    /// <summary>
    /// First name
    /// </summary>
    [JsonPropertyName("first_name")]
    public required string FirstName { get; set; }

    /// <summary>
    /// Last name
    /// </summary>
    [JsonPropertyName("last_name")]
    public required string LastName { get; set; }

    /// <summary>
    /// Job title
    /// </summary>
    [JsonPropertyName("title")]
    public string? Title { get; set; }

    /// <summary>
    /// Office phone number
    /// </summary>
    [JsonPropertyName("office_phone")]
    public string? OfficePhone { get; set; }

    /// <summary>
    /// Mobile phone number (digits only)
    /// </summary>
    [JsonPropertyName("mobile_phone")]
    public string? MobilePhone { get; set; }

    /// <summary>
    /// Preferred language (e.g. en_US, fr_FR)
    /// </summary>
    [JsonPropertyName("language")]
    public Languages? Language { get; set; }

    /// <summary>
    /// IANA timezone identifier (e.g. America/Montreal)
    /// </summary>
    [JsonPropertyName("timezone")]
    public string? Timezone { get; set; }

    [JsonPropertyName("password")]
    public string? Password { get; set; }

    /// <summary>
    /// Email address, used as the login username
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Minimum entropy requirement for the password
    /// </summary>
    [JsonPropertyName("password_strength_requirement")]
    public PasswordStrengthRequirement? PasswordStrengthRequirement { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
