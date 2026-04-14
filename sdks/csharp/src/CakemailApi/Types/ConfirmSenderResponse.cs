using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ConfirmSenderResponse
{
    /// <summary>
    /// Whether the sender was confirmed
    /// </summary>
    [JsonPropertyName("confirmed")]
    public bool? Confirmed { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Confirmed sender details
    /// </summary>
    [JsonPropertyName("data")]
    public required SenderFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
