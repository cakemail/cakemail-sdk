using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record InternalServerErrorMessage
{
    [JsonPropertyName("msg")]
    public required string Msg { get; set; }

    [JsonPropertyName("type")]
    public string? Type { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
