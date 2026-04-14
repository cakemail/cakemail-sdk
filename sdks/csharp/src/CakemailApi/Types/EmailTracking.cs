using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailTracking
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

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
