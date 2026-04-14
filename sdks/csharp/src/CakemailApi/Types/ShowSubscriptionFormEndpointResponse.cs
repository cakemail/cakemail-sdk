using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ShowSubscriptionFormEndpointResponse
{
    [JsonPropertyName("data")]
    public required SubscriptionFormEndpointResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
