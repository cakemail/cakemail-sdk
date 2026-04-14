using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailSenderResponse
{
    /// <summary>
    /// Sender identifier
    /// </summary>
    [JsonPropertyName("id")]
    public string? Id { get; set; }

    /// <summary>
    /// Sender display name
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// Sender email address
    /// </summary>
    [JsonPropertyName("email")]
    public string? Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
