using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record User
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public bool? SkipVerification { get; set; }

    /// <summary>
    /// First name
    /// </summary>
    public required string FirstName { get; set; }

    /// <summary>
    /// Last name
    /// </summary>
    public required string LastName { get; set; }

    /// <summary>
    /// Job title
    /// </summary>
    public string? Title { get; set; }

    /// <summary>
    /// Office phone number
    /// </summary>
    public string? OfficePhone { get; set; }

    /// <summary>
    /// Mobile phone number (digits only)
    /// </summary>
    public string? MobilePhone { get; set; }

    /// <summary>
    /// Preferred language (e.g. en_US, fr_FR)
    /// </summary>
    public Languages? Language { get; set; }

    /// <summary>
    /// IANA timezone identifier (e.g. America/Montreal)
    /// </summary>
    public string? Timezone { get; set; }

    /// <summary>
    /// Password (only when creating confirmed users with skip_verification permission)
    /// </summary>
    public string? Password { get; set; }

    /// <summary>
    /// Email address, used as the login username
    /// </summary>
    public required string Email { get; set; }

    /// <summary>
    /// Minimum entropy requirement for the password
    /// </summary>
    public PasswordStrengthRequirement? PasswordStrengthRequirement { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
