using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EnhancedFormContent
{
    /// <summary>
    /// JSON content of the form
    /// </summary>
    [JsonPropertyName("json")]
    public object? Json { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
