using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TagFullResponse
{
    /// <summary>
    /// Tag value
    /// </summary>
    [JsonPropertyName("tag")]
    public required string Tag { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
