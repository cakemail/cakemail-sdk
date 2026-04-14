using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record DkimKeysResponse
{
    /// <summary>
    /// List of DKIM keys
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<DkimKeyFullResponse> Data { get; set; } = new List<DkimKeyFullResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
