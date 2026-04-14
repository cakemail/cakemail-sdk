using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListSummaryResponse
{
    /// <summary>
    /// Unique list identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// List name
    /// </summary>
    [JsonPropertyName("name")]
    public required string Name { get; set; }

    /// <summary>
    /// List status: active, archived, or deleted
    /// </summary>
    [JsonPropertyName("status")]
    public required string Status { get; set; }

    /// <summary>
    /// Default language for the list (e.g. en_US)
    /// </summary>
    [JsonPropertyName("language")]
    public required string Language { get; set; }

    /// <summary>
    /// Creation timestamp (Unix epoch)
    /// </summary>
    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    /// <summary>
    /// Default sender identity for campaigns
    /// </summary>
    [JsonPropertyName("default_sender")]
    public required ListSenderResponse DefaultSender { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
