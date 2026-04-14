using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UsersResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<UserSummaryResponse> Data { get; set; } = new List<UserSummaryResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
