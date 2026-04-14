using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionEmailBlueprintSettings
{
    [JsonPropertyName("tracking")]
    public ActionTracking? Tracking { get; set; }

    [JsonPropertyName("content")]
    public required ActionContent Content { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
