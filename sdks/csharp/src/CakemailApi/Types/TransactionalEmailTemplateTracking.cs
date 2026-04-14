using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TransactionalEmailTemplateTracking
{
    /// <summary>
    /// Append additional tracking parameters on all links (should be URL encoded)
    /// </summary>
    [JsonPropertyName("additional_params")]
    public string? AdditionalParams { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
