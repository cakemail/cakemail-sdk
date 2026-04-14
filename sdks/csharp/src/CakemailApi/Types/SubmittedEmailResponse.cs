using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SubmittedEmailResponse
{
    /// <summary>
    /// Unique identifier of the submitted email
    /// </summary>
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    /// <summary>
    /// Submission status of the email
    /// </summary>
    [JsonPropertyName("status")]
    public required SubmitEmailApiStatus Status { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
