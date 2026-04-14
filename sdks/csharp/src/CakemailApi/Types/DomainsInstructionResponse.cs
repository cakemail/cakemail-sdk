using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DomainsInstructionResponse
{
    [JsonPropertyName("bounce")]
    public IEnumerable<DomainInstructionResponse> Bounce { get; set; } =
        new List<DomainInstructionResponse>();

    [JsonPropertyName("tracking")]
    public IEnumerable<DomainInstructionResponse> Tracking { get; set; } =
        new List<DomainInstructionResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
