using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailTrackingResponse
{
    /// <summary>
    /// Whether open tracking is enabled
    /// </summary>
    [JsonPropertyName("opens")]
    public required bool Opens { get; set; }

    /// <summary>
    /// Whether HTML click tracking is enabled
    /// </summary>
    [JsonPropertyName("clicks_html")]
    public required bool ClicksHtml { get; set; }

    /// <summary>
    /// Whether text click tracking is enabled
    /// </summary>
    [JsonPropertyName("clicks_text")]
    public required bool ClicksText { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
