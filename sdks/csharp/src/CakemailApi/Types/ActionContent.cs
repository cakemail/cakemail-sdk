using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionContent
{
    /// <summary>
    /// Email subject line
    /// </summary>
    [JsonPropertyName("subject")]
    public string? Subject { get; set; }

    /// <summary>
    /// HTML content of the email
    /// </summary>
    [JsonPropertyName("html")]
    public string? Html { get; set; }

    /// <summary>
    /// Plain text content of the email
    /// </summary>
    [JsonPropertyName("text")]
    public string? Text { get; set; }

    /// <summary>
    /// JSON content of the email (BEE editor format)
    /// </summary>
    [JsonPropertyName("json")]
    public object? Json { get; set; }

    /// <summary>
    /// Content type of the email
    /// </summary>
    [JsonPropertyName("type")]
    public ContentType? Type { get; set; }

    /// <summary>
    /// Character encoding of the email content
    /// </summary>
    [JsonPropertyName("encoding")]
    public Encoding? Encoding { get; set; }

    /// <summary>
    /// Template to use for the campaign content
    /// </summary>
    [JsonPropertyName("template")]
    public Template? Template { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
