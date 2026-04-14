using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record InterestResponse
{
    /// <summary>
    /// Interest details
    /// </summary>
    [JsonPropertyName("data")]
    public required InterestFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
