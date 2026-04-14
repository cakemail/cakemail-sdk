using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TemplateContentResponse
{
    /// <summary>
    /// Content type of the template
    /// </summary>
    [JsonPropertyName("type")]
    public required TemplateTypeEnum Type { get; set; }

    /// <summary>
    /// Email subject line
    /// </summary>
    [JsonPropertyName("subject")]
    public string? Subject { get; set; }

    /// <summary>
    /// HTML content of the template
    /// </summary>
    [JsonPropertyName("html")]
    public string? Html { get; set; }

    /// <summary>
    /// Plain text content of the template
    /// </summary>
    [JsonPropertyName("text")]
    public string? Text { get; set; }

    /// <summary>
    /// JSON representation of the template
    /// </summary>
    [JsonPropertyName("json")]
    public object? Json { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
