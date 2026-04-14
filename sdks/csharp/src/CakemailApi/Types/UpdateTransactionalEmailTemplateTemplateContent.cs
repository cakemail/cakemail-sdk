using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UpdateTransactionalEmailTemplateTemplateContent
{
    [JsonPropertyName("type")]
    public ContentType? Type { get; set; }

    [JsonPropertyName("subject")]
    public required string Subject { get; set; }

    [JsonPropertyName("json")]
    public object? Json { get; set; }

    [JsonPropertyName("html")]
    public string? Html { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
