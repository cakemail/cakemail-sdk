using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountOwner
{
    /// <summary>
    /// ID of the user to set as account owner
    /// </summary>
    [JsonPropertyName("user_id")]
    public required int UserId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
