using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ChangePassword
{
    /// <summary>
    /// Current password (required unless caller has admin override)
    /// </summary>
    [JsonPropertyName("current")]
    public string? Current { get; set; }

    /// <summary>
    /// New password (minimum 8 characters)
    /// </summary>
    [JsonPropertyName("new")]
    public required string New { get; set; }

    [JsonPropertyName("password_strength_requirement")]
    public PasswordStrengthRequirement? PasswordStrengthRequirement { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
