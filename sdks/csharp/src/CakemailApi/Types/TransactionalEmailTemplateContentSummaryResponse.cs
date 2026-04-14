using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TransactionalEmailTemplateContentSummaryResponse
{
    [JsonPropertyName("subject")]
    public string? Subject { get; set; }

    [JsonPropertyName("type")]
    public required ContentType Type { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
