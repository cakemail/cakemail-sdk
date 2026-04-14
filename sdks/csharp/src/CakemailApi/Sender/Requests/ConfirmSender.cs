using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ConfirmSender
{
    /// <summary>
    /// Confirmation token from the verification email
    /// </summary>
    [JsonPropertyName("confirmation_id")]
    public required string ConfirmationId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
