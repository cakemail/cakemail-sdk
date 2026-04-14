using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RequestedByUser
{
    /// <summary>
    /// Email of the user who requested the task
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// User id
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
