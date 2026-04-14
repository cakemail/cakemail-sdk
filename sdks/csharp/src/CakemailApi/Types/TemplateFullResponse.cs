using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TemplateFullResponse
{
    /// <summary>
    /// Unique identifier of the template
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Name of the template
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// Description of the template
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    /// <summary>
    /// Creation timestamp as Unix epoch
    /// </summary>
    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    /// <summary>
    /// Last update timestamp as Unix epoch
    /// </summary>
    [JsonPropertyName("updated_on")]
    public required int UpdatedOn { get; set; }

    /// <summary>
    /// Tags associated with the template
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Whether the current user owns the template
    /// </summary>
    [JsonPropertyName("is_owner")]
    public bool? IsOwner { get; set; }

    /// <summary>
    /// Sharing configuration for the template
    /// </summary>
    [JsonPropertyName("sharing")]
    public TemplateSharing? Sharing { get; set; }

    /// <summary>
    /// Thumbnail URL (deprecated)
    /// </summary>
    [JsonPropertyName("thumbnail")]
    public string? Thumbnail { get; set; }

    /// <summary>
    /// URL to the template thumbnail image
    /// </summary>
    [JsonPropertyName("thumbnail_url")]
    public string? ThumbnailUrl { get; set; }

    /// <summary>
    /// Template content
    /// </summary>
    [JsonPropertyName("content")]
    public required TemplateContentResponse Content { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
