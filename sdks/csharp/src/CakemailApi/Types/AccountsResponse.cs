using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<AccountSummaryResponse> Data { get; set; } =
        new List<AccountSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
