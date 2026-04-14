using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendTestTransactionalEmailTemplateResponse
{
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("sent")]
    public bool? Sent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
