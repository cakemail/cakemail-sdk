using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record BrowserInfo
{
    /// <summary>
    /// Browser name
    /// </summary>
    [JsonPropertyName("family")]
    public string? Family { get; set; }

    /// <summary>
    /// Browser version
    /// </summary>
    [JsonPropertyName("version")]
    public string? Version { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
