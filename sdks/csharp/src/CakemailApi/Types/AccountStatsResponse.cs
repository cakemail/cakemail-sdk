using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountStatsResponse
{
    /// <summary>
    /// Account statistics
    /// </summary>
    [JsonPropertyName("data")]
    public required AccountStatResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
