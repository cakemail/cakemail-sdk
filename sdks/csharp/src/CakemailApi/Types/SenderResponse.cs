using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SenderResponse
{
    /// <summary>
    /// Sender details
    /// </summary>
    [JsonPropertyName("data")]
    public required SenderFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
