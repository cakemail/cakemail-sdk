using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ScheduleCampaign
{
    /// <summary>
    /// A UNIX timestamp in the future
    /// </summary>
    [JsonPropertyName("date")]
    public int? Date { get; set; }

    /// <summary>
    /// Required to be true if the html message is empty
    /// </summary>
    [JsonPropertyName("html_empty")]
    public bool? HtmlEmpty { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
