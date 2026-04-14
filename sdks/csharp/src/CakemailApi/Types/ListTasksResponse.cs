using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListTasksResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of tasks
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<TaskFullResponse> Data { get; set; } = new List<TaskFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
