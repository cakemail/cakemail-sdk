using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ImportContactData
{
    /// <summary>
    /// Contact's email address
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    /// <summary>
    /// Custom attributes to set on the contact
    /// </summary>
    [JsonPropertyName("custom_attributes")]
    public IEnumerable<CustomAttribute>? CustomAttributes { get; set; }

    /// <summary>
    /// Tags to assign to the contact
    /// </summary>
    [JsonPropertyName("tags")]
    public IEnumerable<string>? Tags { get; set; }

    /// <summary>
    /// Interests to assign to the contact
    /// </summary>
    [JsonPropertyName("interests")]
    public IEnumerable<string>? Interests { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
