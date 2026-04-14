using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RenderFormResponse
{
    /// <summary>
    /// Rendered HTML content of the form
    /// </summary>
    [JsonPropertyName("data")]
    public string? Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
