using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SuspendAccountResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("suspended")]
    public bool? Suspended { get; set; }

    [JsonPropertyName("data")]
    public required AccountSummaryResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
