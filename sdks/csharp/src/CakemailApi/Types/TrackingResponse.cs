using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TrackingResponse
{
    /// <summary>
    /// Whether open tracking is enabled
    /// </summary>
    [JsonPropertyName("opens")]
    public bool? Opens { get; set; }

    /// <summary>
    /// Whether HTML click tracking is enabled
    /// </summary>
    [JsonPropertyName("clicks_html")]
    public bool? ClicksHtml { get; set; }

    /// <summary>
    /// Whether text click tracking is enabled
    /// </summary>
    [JsonPropertyName("clicks_text")]
    public bool? ClicksText { get; set; }

    /// <summary>
    /// Extra tracking query parameters
    /// </summary>
    [JsonPropertyName("additional_params")]
    public string? AdditionalParams { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
