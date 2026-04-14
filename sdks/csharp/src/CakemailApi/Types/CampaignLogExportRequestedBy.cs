using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CampaignLogExportRequestedBy
{
    /// <summary>
    /// User id
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    /// <summary>
    /// User email
    /// </summary>
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
