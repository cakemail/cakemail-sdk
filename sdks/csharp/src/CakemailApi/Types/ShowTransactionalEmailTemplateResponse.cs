using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ShowTransactionalEmailTemplateResponse
{
    [JsonPropertyName("data")]
    public required TransactionalEmailTemplateFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
