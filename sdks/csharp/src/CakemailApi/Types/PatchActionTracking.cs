using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchActionTracking
{
    [JsonPropertyName("opens")]
    public bool? Opens { get; set; }

    [JsonPropertyName("clicks_html")]
    public bool? ClicksHtml { get; set; }

    [JsonPropertyName("clicks_text")]
    public bool? ClicksText { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
