using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailApiStatsResponse
{
    /// <summary>
    /// Applied filter parameters
    /// </summary>
    [JsonPropertyName("parameters")]
    public required FilterParameters Parameters { get; set; }

    /// <summary>
    /// Statistics per interval
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<EmailApiStatsIntervalResponse> Data { get; set; } =
        new List<EmailApiStatsIntervalResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
