using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ContactsExportsResponse
{
    /// <summary>
    /// Pagination metadata
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of contact exports
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<ContactsExportFullResponse> Data { get; set; } =
        new List<ContactsExportFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
