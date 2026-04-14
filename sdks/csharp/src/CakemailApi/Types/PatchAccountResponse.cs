using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchAccountResponse
{
    [JsonPropertyName("data")]
    public required AccountFullResponse Data { get; set; }

    [JsonPropertyName("warnings")]
    public IEnumerable<object>? Warnings { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
