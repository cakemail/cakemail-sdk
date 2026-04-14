using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TemplateCreated
{
    /// <summary>
    /// ID of the created template
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the template was created
    /// </summary>
    [JsonPropertyName("created")]
    public bool? Created { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
