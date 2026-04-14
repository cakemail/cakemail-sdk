using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListTransactionalEmailTemplateResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<TransactionalEmailTemplateSummaryResponse> Data { get; set; } =
        new List<TransactionalEmailTemplateSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
