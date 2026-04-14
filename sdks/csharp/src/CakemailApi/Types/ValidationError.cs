using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record ValidationError
{
    [JsonPropertyName("loc")]
    public IEnumerable<OneOf<string, int>> Loc { get; set; } = new List<OneOf<string, int>>();

    [JsonPropertyName("msg")]
    public required string Msg { get; set; }

    [JsonPropertyName("type")]
    public required string Type { get; set; }

    [JsonPropertyName("input")]
    public object? Input { get; set; }

    [JsonPropertyName("ctx")]
    public object? Ctx { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
