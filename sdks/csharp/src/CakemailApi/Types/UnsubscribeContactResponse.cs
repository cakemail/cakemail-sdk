using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UnsubscribeContactResponse
{
    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Subscription status of the contact
    /// </summary>
    [JsonPropertyName("subscribed")]
    public bool? Subscribed { get; set; }

    /// <summary>
    /// Unsubscribed contact details
    /// </summary>
    [JsonPropertyName("data")]
    public required ContactFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
