using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResetPasswordConfirm
{
    /// <summary>
    /// Password reset token received via email
    /// </summary>
    [JsonPropertyName("token")]
    public required string Token { get; set; }

    /// <summary>
    /// New password to set
    /// </summary>
    [JsonPropertyName("password")]
    public required string Password { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
