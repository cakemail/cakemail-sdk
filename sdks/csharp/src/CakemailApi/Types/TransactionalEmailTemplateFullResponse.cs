using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TransactionalEmailTemplateFullResponse
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("name")]
    public required string Name { get; set; }

    [JsonPropertyName("status")]
    public required string Status { get; set; }

    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    [JsonPropertyName("updated_on")]
    public int? UpdatedOn { get; set; }

    [JsonPropertyName("cc")]
    public IEnumerable<string>? Cc { get; set; }

    [JsonPropertyName("reply_to")]
    public string? ReplyTo { get; set; }

    [JsonPropertyName("sender")]
    public required SenderInfo Sender { get; set; }

    [JsonPropertyName("content")]
    public required TransactionalEmailTemplateContent Content { get; set; }

    [JsonPropertyName("thumbnail_url")]
    public required string ThumbnailUrl { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
