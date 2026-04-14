using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record OperatingSystemInfo
{
    /// <summary>
    /// Operating system name
    /// </summary>
    [JsonPropertyName("family")]
    public string? Family { get; set; }

    /// <summary>
    /// Operating system version
    /// </summary>
    [JsonPropertyName("version")]
    public string? Version { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
