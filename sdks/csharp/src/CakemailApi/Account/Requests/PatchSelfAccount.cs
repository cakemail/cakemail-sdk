using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchSelfAccount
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

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
