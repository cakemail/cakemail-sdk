using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SystemEmailsTemplates
{
    [JsonPropertyName("account_confirm")]
    public IEnumerable<SystemEmailTemplate>? AccountConfirm { get; set; }

    [JsonPropertyName("user_confirm")]
    public IEnumerable<SystemEmailTemplate>? UserConfirm { get; set; }

    [JsonPropertyName("sender_confirm")]
    public IEnumerable<SystemEmailTemplate>? SenderConfirm { get; set; }

    [JsonPropertyName("password_reset")]
    public IEnumerable<SystemEmailTemplate>? PasswordReset { get; set; }

    [JsonPropertyName("contact_double_opt_in")]
    public IEnumerable<SystemEmailTemplate>? ContactDoubleOptIn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
