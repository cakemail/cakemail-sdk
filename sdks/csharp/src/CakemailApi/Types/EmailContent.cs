using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailContent
{
    /// <summary>
    /// Email subject line
    /// </summary>
    [JsonPropertyName("subject")]
    public required string Subject { get; set; }

    /// <summary>
    /// HTML body of the email
    /// </summary>
    [JsonPropertyName("html")]
    public string? Html { get; set; }

    /// <summary>
    /// Plain text body of the email
    /// </summary>
    [JsonPropertyName("text")]
    public string? Text { get; set; }

    /// <summary>
    /// Template to use for the email content
    /// </summary>
    [JsonPropertyName("template")]
    public Template? Template { get; set; }

    /// <summary>
    /// Character encoding for HTML or text content
    /// </summary>
    [JsonPropertyName("encoding")]
    public Encoding? Encoding { get; set; }

    /// <summary>
    /// Custom attributes for template personalization
    /// </summary>
    [JsonPropertyName("custom_attributes")]
    public IEnumerable<TemplateCustomAttributes>? CustomAttributes { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
