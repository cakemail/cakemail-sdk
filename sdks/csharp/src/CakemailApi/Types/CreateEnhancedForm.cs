using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateEnhancedForm
{
    /// <summary>
    /// Description of the form
    /// </summary>
    [JsonPropertyName("description")]
    public string? Description { get; set; }

    /// <summary>
    /// Tags of the form
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Instead of the usual API reply, redirect to this URL when submitting the form.
    /// </summary>
    [JsonPropertyName("post_redirect_url")]
    public string? PostRedirectUrl { get; set; }

    /// <summary>
    /// Redirect to this URL after the double opt in callback.
    /// </summary>
    [JsonPropertyName("double_opt_in_redirect_url")]
    public string? DoubleOptInRedirectUrl { get; set; }

    [JsonPropertyName("type")]
    public string? Type { get; set; }

    /// <summary>
    /// List ID
    /// </summary>
    [JsonPropertyName("list_id")]
    public required int ListId { get; set; }

    /// <summary>
    /// Name of the form
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// Recaptcha configuration
    /// </summary>
    [JsonPropertyName("recaptcha")]
    public Recaptcha? Recaptcha { get; set; }

    /// <summary>
    /// Content of the form
    /// </summary>
    [JsonPropertyName("content")]
    public EnhancedFormContent? Content { get; set; }

    /// <summary>
    /// Branding type - either 'smart' or 'basic'
    /// </summary>
    [JsonPropertyName("branding")]
    public FormBranding? Branding { get; set; }

    /// <summary>
    /// Whether to use double opt in
    /// </summary>
    [JsonPropertyName("double_opt_in")]
    public bool? DoubleOptIn { get; set; }

    /// <summary>
    /// Whether to process the form submission asynchronously.
    /// </summary>
    [JsonPropertyName("async_processing")]
    public bool? AsyncProcessing { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
