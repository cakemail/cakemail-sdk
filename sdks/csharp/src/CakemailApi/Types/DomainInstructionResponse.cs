using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DomainInstructionResponse
{
    [JsonPropertyName("entry")]
    public required string Entry { get; set; }

    [JsonPropertyName("valid")]
    public required bool Valid { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
