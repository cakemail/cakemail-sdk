using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UserConfirmation
{
    /// <summary>
    /// Confirmation hash from the verification email
    /// </summary>
    [JsonPropertyName("confirmation")]
    public required string Confirmation { get; set; }

    /// <summary>
    /// Password to set for the new account (minimum 8 characters)
    /// </summary>
    [JsonPropertyName("password")]
    public required string Password { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
