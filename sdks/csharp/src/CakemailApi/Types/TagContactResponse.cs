using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TagContactResponse
{
    [JsonPropertyName("tagged")]
    public bool? Tagged { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
