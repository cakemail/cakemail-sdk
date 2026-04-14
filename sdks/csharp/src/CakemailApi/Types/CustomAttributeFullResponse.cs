using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CustomAttributeFullResponse
{
    /// <summary>
    /// Name of the custom attribute
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// Data type of the custom attribute
    /// </summary>
    [JsonPropertyName("type")]
    public CustomAttributeType? Type { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
