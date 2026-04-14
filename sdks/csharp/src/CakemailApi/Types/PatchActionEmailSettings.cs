using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchActionEmailSettings
{
    [JsonPropertyName("tracking")]
    public PatchActionTracking? Tracking { get; set; }

    [JsonPropertyName("content")]
    public PatchActionContent? Content { get; set; }

    [JsonPropertyName("sender")]
    public Sender? Sender { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
