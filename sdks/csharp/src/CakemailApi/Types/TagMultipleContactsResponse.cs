using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TagMultipleContactsResponse
{
    [JsonPropertyName("tagged")]
    public bool? Tagged { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
