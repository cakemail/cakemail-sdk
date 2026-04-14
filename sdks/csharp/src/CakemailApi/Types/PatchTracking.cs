using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchTracking
{
    /// <summary>
    /// Enable the tracking of opens (only available for the HTML version)
    /// </summary>
    [JsonPropertyName("opens")]
    public bool? Opens { get; set; }

    /// <summary>
    /// Enable the tracking of link clicks in the HTML version
    /// </summary>
    [JsonPropertyName("clicks_html")]
    public bool? ClicksHtml { get; set; }

    /// <summary>
    /// Enable the tracking of link clicks in the text version
    /// </summary>
    [JsonPropertyName("clicks_text")]
    public bool? ClicksText { get; set; }

    /// <summary>
    /// Append additional tracking parameters on all link (should be URL encoded)
    /// </summary>
    [JsonPropertyName("additional_params")]
    public string? AdditionalParams { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
