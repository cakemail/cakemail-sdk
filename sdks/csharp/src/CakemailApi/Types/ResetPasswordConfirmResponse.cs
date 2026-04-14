using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResetPasswordConfirmResponse
{
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("password_reset")]
    public bool? PasswordReset { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
