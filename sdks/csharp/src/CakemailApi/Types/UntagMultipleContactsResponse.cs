using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UntagMultipleContactsResponse
{
    [JsonPropertyName("untagged")]
    public bool? Untagged { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
