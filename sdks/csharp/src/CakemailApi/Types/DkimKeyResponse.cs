using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DkimKeyResponse
{
    /// <summary>
    /// DKIM key details
    /// </summary>
    [JsonPropertyName("data")]
    public required DkimKeyFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
