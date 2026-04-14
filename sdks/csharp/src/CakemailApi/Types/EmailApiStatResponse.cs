using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailApiStatResponse
{
    /// <summary>
    /// Number of emails submitted via Email API
    /// </summary>
    [JsonPropertyName("submitted")]
    public int? Submitted { get; set; }

    /// <summary>
    /// Number of emails delivered via Email API
    /// </summary>
    [JsonPropertyName("delivered")]
    public int? Delivered { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
