using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AccountOwnerResponse
{
    /// <summary>
    /// ID of the user who owns this account, null if no owner is set
    /// </summary>
    [JsonPropertyName("user_id")]
    public string? UserId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
