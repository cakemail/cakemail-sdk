using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionEmailSettings
{
    [JsonPropertyName("tracking")]
    public ActionTracking? Tracking { get; set; }

    [JsonPropertyName("content")]
    public required ActionContent Content { get; set; }

    [JsonPropertyName("sender")]
    public required Sender Sender { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
