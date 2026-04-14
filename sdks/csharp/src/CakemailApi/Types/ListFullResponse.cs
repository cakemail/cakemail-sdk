using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListFullResponse
{
    /// <summary>
    /// Unique list identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// List name
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// List status: active, archived, or deleted
    /// </summary>
    [JsonPropertyName("status")]
    public required string Status { get; set; }

    /// <summary>
    /// Whether the anti-spam policy has been accepted
    /// </summary>
    [JsonPropertyName("policy_accepted")]
    public bool? PolicyAccepted { get; set; }

    /// <summary>
    /// Default language for the list (e.g. en_US)
    /// </summary>
    [JsonPropertyName("language")]
    public required string Language { get; set; }

    /// <summary>
    /// Creation timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("created_on")]
    public required int CreatedOn { get; set; }

    /// <summary>
    /// Default sender identity for campaigns
    /// </summary>
    [JsonPropertyName("default_sender")]
    public required ListSenderResponse DefaultSender { get; set; }

    /// <summary>
    /// Redirect URLs after subscription events
    /// </summary>
    [JsonPropertyName("redirections")]
    public required ListRedirectionsResponse Redirections { get; set; }

    /// <summary>
    /// Hosted page URLs for subscription management
    /// </summary>
    [JsonPropertyName("pages")]
    public required ListPagesResponse Pages { get; set; }

    /// <summary>
    /// Webhook configuration for list events
    /// </summary>
    [JsonPropertyName("webhook")]
    public required ListWebhookResponse Webhook { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
