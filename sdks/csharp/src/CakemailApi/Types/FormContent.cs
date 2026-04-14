using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record FormContent
{
    /// <summary>
    /// The HTML content representing the form that can be embedded on a website
    /// </summary>
    [JsonPropertyName("embedded")]
    public string? Embedded { get; set; }

    /// <summary>
    /// The HTML content representing the hosted version of the form
    /// </summary>
    [JsonPropertyName("linked")]
    public string? Linked { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
