using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchEmailGroupIdResponse
{
    /// <summary>
    /// Email group id
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// Object type
    /// </summary>
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    /// <summary>
    /// Whether the email group id was updated
    /// </summary>
    [JsonPropertyName("updated")]
    public bool? Updated { get; set; }

    /// <summary>
    /// Updated email group id details
    /// </summary>
    [JsonPropertyName("data")]
    public required RelayGroupId Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
