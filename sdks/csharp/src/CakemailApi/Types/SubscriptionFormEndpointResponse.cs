using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SubscriptionFormEndpointResponse
{
    /// <summary>
    /// Unique identifier for the subscription form endpoint
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Whether the subscription form is enabled
    /// </summary>
    [JsonPropertyName("enabled")]
    public required bool Enabled { get; set; }

    /// <summary>
    /// Name of the subscription form
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// reCaptcha Domain
    /// </summary>
    [JsonPropertyName("domain")]
    public string? Domain { get; set; }

    /// <summary>
    /// reCaptcha Secret key
    /// </summary>
    [JsonPropertyName("secret")]
    public string? Secret { get; set; }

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
    /// URL to submit the form to
    /// </summary>
    [JsonPropertyName("submission_url")]
    public string? SubmissionUrl { get; set; }

    /// <summary>
    /// Whether to process the form asynchronously
    /// </summary>
    [JsonPropertyName("async_processing")]
    public bool? AsyncProcessing { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
