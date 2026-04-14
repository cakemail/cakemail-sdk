using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record LinkFullResponse
{
    /// <summary>
    /// Unique identifier for the link
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Current status of the link
    /// </summary>
    [JsonPropertyName("status")]
    public required string Status { get; set; }

    /// <summary>
    /// URL the link points to
    /// </summary>
    [JsonPropertyName("link_to")]
    public required string LinkTo { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
