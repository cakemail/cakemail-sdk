using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EnhancedFormResponse
{
    /// <summary>
    /// Unique identifier for the subscription form endpoint
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// List ID
    /// </summary>
    [JsonPropertyName("list_id")]
    public int? ListId { get; set; }

    /// <summary>
    /// Whether the subscription form is enabled
    /// </summary>
    [JsonPropertyName("enabled")]
    public bool? Enabled { get; set; }

    /// <summary>
    /// Name of the subscription form
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// URL to redirect to after form submission
    /// </summary>
    [JsonPropertyName("post_redirect_url")]
    public string? PostRedirectUrl { get; set; }

    /// <summary>
    /// Whether to use double opt-in
    /// </summary>
    [JsonPropertyName("double_opt_in")]
    public bool? DoubleOptIn { get; set; }

    /// <summary>
    /// URL to redirect to after double opt-in
    /// </summary>
    [JsonPropertyName("double_opt_in_redirect_url")]
    public string? DoubleOptInRedirectUrl { get; set; }

    /// <summary>
    /// URL to render the public published content of the form
    /// </summary>
    [JsonPropertyName("published_url")]
    public string? PublishedUrl { get; set; }

    /// <summary>
    /// URL to submit the form to
    /// </summary>
    [JsonPropertyName("submission_url")]
    public string? SubmissionUrl { get; set; }

    /// <summary>
    /// Whether to process the form asynchronously
    /// </summary>
    [JsonPropertyName("async_processing")]
    public bool? AsyncProcessing { get; set; }

    /// <summary>
    /// Branding type - either 'smart' or 'basic'
    /// </summary>
    [JsonPropertyName("branding")]
    public FormBranding? Branding { get; set; }

    /// <summary>
    /// Date and time the form was created
    /// </summary>
    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    /// <summary>
    /// Date and time the form was last updated
    /// </summary>
    [JsonPropertyName("updated_on")]
    public int? UpdatedOn { get; set; }

    /// <summary>
    /// Date and time the form was published
    /// </summary>
    [JsonPropertyName("published_on")]
    public int? PublishedOn { get; set; }

    /// <summary>
    /// User who last edited the form
    /// </summary>
    [JsonPropertyName("edited_by")]
    public FormUser? EditedBy { get; set; }

    /// <summary>
    /// Thumbnail URL
    /// </summary>
    [JsonPropertyName("thumbnail_url")]
    public string? ThumbnailUrl { get; set; }

    /// <summary>
    /// reCaptcha
    /// </summary>
    [JsonPropertyName("recaptcha")]
    public Recaptcha? Recaptcha { get; set; }

    /// <summary>
    /// Description of the subscription form
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    /// <summary>
    /// Tags of the subscription form
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Content of the form
    /// </summary>
    [JsonPropertyName("content")]
    public EnhancedFormContent? Content { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
