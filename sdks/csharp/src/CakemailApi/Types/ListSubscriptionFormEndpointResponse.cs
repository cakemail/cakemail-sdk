using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListSubscriptionFormEndpointResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<SubscriptionFormEndpointResponse> Data { get; set; } =
        new List<SubscriptionFormEndpointResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
