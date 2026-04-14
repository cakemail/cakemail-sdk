using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignContent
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

    /// <summary>
    /// Blueprint to use for the campaign content
    /// </summary>
    [JsonPropertyName("blueprint")]
    public CampaignBlueprintId? Blueprint { get; set; }

    /// <summary>
    /// Include a default unsubscribe link in the email
    /// </summary>
    [JsonPropertyName("default_unsubscribe_link")]
    public bool? DefaultUnsubscribeLink { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
