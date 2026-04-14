using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record FilterParameters
{
    /// <summary>
    /// Start of the reporting period
    /// </summary>
    [JsonPropertyName("start_time")]
    public OneOf<int, DateTime>? StartTime { get; set; }

    /// <summary>
    /// End of the reporting period
    /// </summary>
    [JsonPropertyName("end_time")]
    public OneOf<int, DateTime>? EndTime { get; set; }

    /// <summary>
    /// Time interval for grouping results
    /// </summary>
    [JsonPropertyName("interval")]
    public string? Interval { get; set; }

    /// <summary>
    /// Data resolution granularity
    /// </summary>
    [JsonPropertyName("resolution")]
    public string? Resolution { get; set; }

    [JsonPropertyName("iso_time")]
    public bool? IsoTime { get; set; }

    /// <summary>
    /// Timezone for date formatting
    /// </summary>
    [JsonPropertyName("timezone")]
    public string? Timezone { get; set; }

    /// <summary>
    /// Tag filters applied to the query
    /// </summary>
    [JsonPropertyName("tags")]
    public object? Tags { get; set; }

    /// <summary>
    /// Provider filters applied to the query
    /// </summary>
    [JsonPropertyName("providers")]
    public object? Providers { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
