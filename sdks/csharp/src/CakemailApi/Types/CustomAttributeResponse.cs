using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CustomAttributeResponse
{
    /// <summary>
    /// Custom attribute details
    /// </summary>
    [JsonPropertyName("data")]
    public required CustomAttributeFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
