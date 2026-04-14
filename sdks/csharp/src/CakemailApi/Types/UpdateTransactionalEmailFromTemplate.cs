using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UpdateTransactionalEmailFromTemplate
{
    [JsonPropertyName("subject")]
    public string? Subject { get; set; }

    [JsonPropertyName("template_id")]
    public required int TemplateId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
