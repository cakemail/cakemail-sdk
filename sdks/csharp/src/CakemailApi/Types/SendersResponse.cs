using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendersResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of senders
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<SenderFullResponse> Data { get; set; } = new List<SenderFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
