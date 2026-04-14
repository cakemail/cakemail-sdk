using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DeleteLogoResponse
{
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("deleted")]
    public bool? Deleted { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
