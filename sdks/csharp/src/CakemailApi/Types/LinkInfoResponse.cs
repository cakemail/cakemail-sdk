using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record LinkInfoResponse
{
    /// <summary>
    /// Link info details
    /// </summary>
    [JsonPropertyName("data")]
    public required LinkInfoFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
