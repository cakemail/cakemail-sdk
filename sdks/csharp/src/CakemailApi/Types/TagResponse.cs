using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TagResponse
{
    /// <summary>
    /// Tag details
    /// </summary>
    [JsonPropertyName("data")]
    public required TagFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
