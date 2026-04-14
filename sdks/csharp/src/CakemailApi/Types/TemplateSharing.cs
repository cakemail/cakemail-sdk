using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TemplateSharing
{
    [JsonPropertyName("shared")]
    public bool? Shared { get; set; }

    [JsonPropertyName("accounts")]
    public IEnumerable<TemplateVisibilityResponse>? Accounts { get; set; }

    [JsonPropertyName("automatic")]
    public bool? Automatic { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
