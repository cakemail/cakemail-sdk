using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendTestEmailResponse
{
    /// <summary>
    /// Recipient email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Type of test email sent
    /// </summary>
    [JsonPropertyName("type")]
    public required TestEmailType Type { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the test email was sent
    /// </summary>
    [JsonPropertyName("sent")]
    public bool? Sent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
