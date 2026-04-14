using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchUser
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public string? FirstName { get; set; }

    public string? LastName { get; set; }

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

    public ChangePassword? Password { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
