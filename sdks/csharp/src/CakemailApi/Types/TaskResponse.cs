using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TaskResponse
{
    /// <summary>
    /// Task details
    /// </summary>
    [JsonPropertyName("data")]
    public required TaskFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
