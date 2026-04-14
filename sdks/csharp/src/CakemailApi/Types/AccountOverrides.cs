using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountOverrides
{
    /// <summary>
    /// Whether reCAPTCHA verification is bypassed for forms
    /// </summary>
    [JsonPropertyName("bypass_recaptcha")]
    public required bool BypassRecaptcha { get; set; }

    /// <summary>
    /// Whether the mailing address is auto-injected into campaigns
    /// </summary>
    [JsonPropertyName("inject_address")]
    public required bool InjectAddress { get; set; }

    /// <summary>
    /// Whether an unsubscribe link is auto-injected
    /// </summary>
    [JsonPropertyName("inject_unsubscribe_link")]
    public required bool InjectUnsubscribeLink { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
