using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DeviceInfo
{
    /// <summary>
    /// Device type (pc, mobile, tablet)
    /// </summary>
    [JsonPropertyName("family")]
    public DeviceFamilyEnum? Family { get; set; }

    /// <summary>
    /// Device manufacturer
    /// </summary>
    [JsonPropertyName("brand")]
    public string? Brand { get; set; }

    /// <summary>
    /// Device model name
    /// </summary>
    [JsonPropertyName("model")]
    public string? Model { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
