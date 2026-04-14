using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Recaptcha
{
    /// <summary>
    /// Google reCaptcha secret key
    /// </summary>
    [JsonPropertyName("secret")]
    public string? Secret { get; set; }

    /// <summary>
    /// domain name hosting the form
    /// </summary>
    [JsonPropertyName("domain")]
    public string? Domain { get; set; }

    /// <summary>
    /// Google reCaptcha site key
    /// </summary>
    [JsonPropertyName("site_key")]
    public string? SiteKey { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
