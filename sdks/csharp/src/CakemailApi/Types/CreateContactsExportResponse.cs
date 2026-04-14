using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateContactsExportResponse
{
    /// <summary>
    /// ID of the created export task
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the export was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    /// <summary>
    /// Created export details
    /// </summary>
    [JsonPropertyName("data")]
    public required ContactsExportFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
