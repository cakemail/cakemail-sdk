using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ContactSimpleResponse
{
    /// <summary>
    /// Unique contact identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Contact email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
