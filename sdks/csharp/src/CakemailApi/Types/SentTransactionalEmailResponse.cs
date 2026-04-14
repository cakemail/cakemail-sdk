using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SentTransactionalEmailResponse
{
    [JsonPropertyName("contact_id")]
    public required int ContactId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
