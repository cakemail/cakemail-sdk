using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendTransactionalEmailTemplateResponse
{
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("sent")]
    public bool? Sent { get; set; }

    [JsonPropertyName("data")]
    public required SentTransactionalEmailResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
