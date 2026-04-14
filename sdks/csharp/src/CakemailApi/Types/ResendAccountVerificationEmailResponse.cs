using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResendAccountVerificationEmailResponse
{
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("verification_resent")]
    public bool? VerificationResent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
