using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DeleteTemplateResponse
{
    /// <summary>
    /// ID of the deleted template
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the template was deleted
    /// </summary>
    [JsonPropertyName("deleted")]
    public bool? Deleted { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
