using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UserInfo
{
    /// <summary>
    /// IP address of the user
    /// </summary>
    [JsonPropertyName("ip")]
    public string? Ip { get; set; }

    /// <summary>
    /// Operating system information
    /// </summary>
    [JsonPropertyName("os")]
    public required OperatingSystemInfo Os { get; set; }

    /// <summary>
    /// Browser information
    /// </summary>
    [JsonPropertyName("browser")]
    public required BrowserInfo Browser { get; set; }

    /// <summary>
    /// Device information
    /// </summary>
    [JsonPropertyName("device")]
    public required DeviceInfo Device { get; set; }

    /// <summary>
    /// Whether the user agent is a bot
    /// </summary>
    [JsonPropertyName("is_bot")]
    public bool? IsBot { get; set; }

    /// <summary>
    /// Raw user agent string
    /// </summary>
    [JsonPropertyName("raw")]
    public string? Raw { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
