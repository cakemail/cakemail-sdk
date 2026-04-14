using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ImportContactInvalidCustomAttributeErrorResponse
{
    [JsonPropertyName("loc")]
    public IEnumerable<string> Loc { get; set; } = new List<string>();

    [JsonPropertyName("msg")]
    public string? Msg { get; set; }

    [JsonPropertyName("code")]
    public int? Code { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
