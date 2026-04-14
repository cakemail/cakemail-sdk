using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UntagContactResponse
{
    [JsonPropertyName("untagged")]
    public bool? Untagged { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
