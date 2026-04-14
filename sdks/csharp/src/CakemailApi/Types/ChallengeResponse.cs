using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ChallengeResponse
{
    /// <summary>
    /// MFA challenge identifier to submit to /token/challenge with a code
    /// </summary>
    [JsonPropertyName("challenge")]
    public required string Challenge { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
