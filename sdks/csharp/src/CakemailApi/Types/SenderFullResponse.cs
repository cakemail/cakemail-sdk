using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SenderFullResponse
{
    /// <summary>
    /// Unique identifier for the sender
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Display name of the sender
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// Email address of the sender
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Whether the sender email is confirmed
    /// </summary>
    [JsonPropertyName("confirmed")]
    public required bool Confirmed { get; set; }

    /// <summary>
    /// Timestamp when the sender was confirmed
    /// </summary>
    [JsonPropertyName("confirmed_on")]
    public int? ConfirmedOn { get; set; }

    /// <summary>
    /// Language for confirmation emails
    /// </summary>
    [JsonPropertyName("language")]
    public Languages? Language { get; set; }

    /// <summary>
    /// Timestamp of the last confirmation email sent
    /// </summary>
    [JsonPropertyName("last_confirmation_sent_on")]
    public int? LastConfirmationSentOn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
