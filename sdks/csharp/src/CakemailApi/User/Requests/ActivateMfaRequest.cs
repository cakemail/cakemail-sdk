using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActivateMfaRequest
{
    /// <summary>
    /// 6 digit code from this MFA method
    /// </summary>
    [JsonPropertyName("code")]
    public required string Code { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
