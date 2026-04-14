using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchActionContent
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

    [JsonPropertyName("type")]
    public ContentType? Type { get; set; }

    [JsonPropertyName("encoding")]
    public Encoding? Encoding { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
