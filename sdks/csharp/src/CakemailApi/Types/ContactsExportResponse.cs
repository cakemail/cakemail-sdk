using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ContactsExportResponse
{
    /// <summary>
    /// Export details
    /// </summary>
    [JsonPropertyName("data")]
    public required ContactsExportFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
