using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record UnifiedFormResponse
{
    /// <summary>
    /// Form details
    /// </summary>
    [JsonPropertyName("data")]
    public required OneOf<FormFullResponse, EnhancedFormResponse> Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
