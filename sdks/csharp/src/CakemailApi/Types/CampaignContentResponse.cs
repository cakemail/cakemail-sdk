using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignContentResponse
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
    /// JSON representation of the email content
    /// </summary>
    [JsonPropertyName("json")]
    public object? Json { get; set; }

    /// <summary>
    /// Content type (HTML, text, or both)
    /// </summary>
    [JsonPropertyName("type")]
    public ContentTypeResponse? Type { get; set; }

    /// <summary>
    /// Content hash for change detection
    /// </summary>
    [JsonPropertyName("hash")]
    public string? Hash { get; set; }

    /// <summary>
    /// Last content update timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("last_updated_on")]
    public int? LastUpdatedOn { get; set; }

    /// <summary>
    /// Character encoding of the content
    /// </summary>
    [JsonPropertyName("encoding")]
    public EncodingResponse? Encoding { get; set; }

    /// <summary>
    /// Whether the default unsubscribe link is included
    /// </summary>
    [JsonPropertyName("default_unsubscribe_link")]
    public bool? DefaultUnsubscribeLink { get; set; }

    /// <summary>
    /// Whether the social sharing bar is included
    /// </summary>
    [JsonPropertyName("social_bar")]
    public bool? SocialBar { get; set; }

    /// <summary>
    /// Email footer content
    /// </summary>
    [JsonPropertyName("footer")]
    public string? Footer { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
