using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListStatsResponse
{
    /// <summary>
    /// Contact list statistics
    /// </summary>
    [JsonPropertyName("data")]
    public required ListStatResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
