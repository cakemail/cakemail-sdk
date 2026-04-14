using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record WorkflowFromBlueprint
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("email_settings")]
    public ActionDefaultEmailSettings? EmailSettings { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
