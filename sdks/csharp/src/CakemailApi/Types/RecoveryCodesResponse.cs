using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RecoveryCodesResponse
{
    /// <summary>
    /// List of recovery codes
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<string> Data { get; set; } = new List<string>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
