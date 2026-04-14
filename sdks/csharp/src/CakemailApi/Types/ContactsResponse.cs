using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ContactsResponse
{
    [JsonPropertyName("pagination")]
    public required PaginationWithCursor Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<ContactFullResponse> Data { get; set; } = new List<ContactFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
