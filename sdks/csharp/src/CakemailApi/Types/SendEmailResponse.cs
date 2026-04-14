using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendEmailResponse
{
    /// <summary>
    /// Recipient email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the email was sent
    /// </summary>
    [JsonPropertyName("sent")]
    public bool? Sent { get; set; }

    /// <summary>
    /// Sent email details
    /// </summary>
    [JsonPropertyName("data")]
    public required TransactionalEmailResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
