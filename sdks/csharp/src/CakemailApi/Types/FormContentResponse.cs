using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record FormContentResponse
{
    /// <summary>
    /// HTML content for linked form
    /// </summary>
    [JsonPropertyName("linked")]
    public string? Linked { get; set; }

    /// <summary>
    /// HTML content for embedded form
    /// </summary>
    [JsonPropertyName("embedded")]
    public string? Embedded { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
