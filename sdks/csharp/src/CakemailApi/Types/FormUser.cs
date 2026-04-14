using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record FormUser
{
    /// <summary>
    /// User ID
    /// </summary>
    [JsonPropertyName("id")]
    public int? Id { get; set; }

    /// <summary>
    /// User email
    /// </summary>
    [JsonPropertyName("email")]
    public string? Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
