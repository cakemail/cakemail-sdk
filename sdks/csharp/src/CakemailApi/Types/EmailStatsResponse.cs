using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailStatsResponse
{
    /// <summary>
    /// Email statistics per date
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<EmailStatResponse> Data { get; set; } = new List<EmailStatResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
