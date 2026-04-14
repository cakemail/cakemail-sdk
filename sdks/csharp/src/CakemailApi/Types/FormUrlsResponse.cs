using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record FormUrlsResponse
{
    /// <summary>
    /// URL for the linked version of the form
    /// </summary>
    [JsonPropertyName("linked")]
    public string? Linked { get; set; }

    /// <summary>
    /// URL for the embedded version of the form
    /// </summary>
    [JsonPropertyName("embedded")]
    public string? Embedded { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
