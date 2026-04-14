using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record FormFullResponse
{
    /// <summary>
    /// Unique identifier for the form
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Name of the form
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// Current status of the form
    /// </summary>
    [JsonPropertyName("status")]
    public required FormStatus Status { get; set; }

    /// <summary>
    /// HTML content of the form
    /// </summary>
    [JsonPropertyName("content")]
    public required FormContentResponse Content { get; set; }

    /// <summary>
    /// Language of the form
    /// </summary>
    [JsonPropertyName("language")]
    public required Languages Language { get; set; }

    /// <summary>
    /// Unix timestamp when the form was created
    /// </summary>
    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    /// <summary>
    /// Unix timestamp when the form was last updated
    /// </summary>
    [JsonPropertyName("last_updated_on")]
    public int? LastUpdatedOn { get; set; }

    /// <summary>
    /// URLs for the form
    /// </summary>
    [JsonPropertyName("url")]
    public required FormUrlsResponse Url { get; set; }

    [JsonPropertyName("thumbnail")]
    public string? Thumbnail { get; set; }

    /// <summary>
    /// URL of the form thumbnail image
    /// </summary>
    [JsonPropertyName("thumbnail_url")]
    public string? ThumbnailUrl { get; set; }

    /// <summary>
    /// Redirect URLs after form actions
    /// </summary>
    [JsonPropertyName("redirections")]
    public required FormRedirectionsResponse Redirections { get; set; }

    /// <summary>
    /// ID of the contact list linked to the form
    /// </summary>
    [JsonPropertyName("list_id")]
    public int? ListId { get; set; }

    /// <summary>
    /// Whether double opt-in is enabled
    /// </summary>
    [JsonPropertyName("double_opt_in")]
    public bool? DoubleOptIn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
