using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record ImportContactsResponse
{
    /// <summary>
    /// Unique identifier for this import batch
    /// </summary>
    [JsonPropertyName("import_id")]
    public string? ImportId { get; set; }

    /// <summary>
    /// IDs of successfully imported contacts
    /// </summary>
    [JsonPropertyName("id")]
    public IEnumerable<int> Id { get; set; } = new List<int>();

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the import succeeded
    /// </summary>
    [JsonPropertyName("imported")]
    public bool? Imported { get; set; }

    /// <summary>
    /// Imported contact details
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<OneOf<ContactFullResponse, ContactSimpleResponse>>? Data { get; set; }

    /// <summary>
    /// Errors encountered during import
    /// </summary>
    [JsonPropertyName("errors")]
    public IEnumerable<
        OneOf<
            ImportContactNotFoundErrorResponse,
            ImportContactInvalidCustomAttributeErrorResponse,
            ImportContactUnknownErrorResponse
        >
    >? Errors { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
