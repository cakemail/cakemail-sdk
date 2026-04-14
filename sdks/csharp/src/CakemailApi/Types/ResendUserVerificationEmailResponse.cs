using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResendUserVerificationEmailResponse
{
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("confirmation_resent")]
    public bool? ConfirmationResent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
