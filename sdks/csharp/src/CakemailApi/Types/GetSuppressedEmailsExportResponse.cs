using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetSuppressedEmailsExportResponse
{
    /// <summary>
    /// Export details
    /// </summary>
    [JsonPropertyName("data")]
    public required SuppressedEmailsExportResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
