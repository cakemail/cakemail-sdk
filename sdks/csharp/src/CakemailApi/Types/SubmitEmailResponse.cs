using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SubmitEmailResponse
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
    /// Whether the email was submitted
    /// </summary>
    [JsonPropertyName("submitted")]
    public bool? Submitted { get; set; }

    /// <summary>
    /// Submitted email details
    /// </summary>
    [JsonPropertyName("data")]
    public required SubmittedEmailResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
