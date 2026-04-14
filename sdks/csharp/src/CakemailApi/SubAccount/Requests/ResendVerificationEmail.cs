using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResendVerificationEmail
{
    /// <summary>
    /// Email address to resend the verification to
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
