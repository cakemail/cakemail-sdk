using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TemplateSharingSummaryResponse
{
    [JsonPropertyName("shared")]
    public bool? Shared { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
