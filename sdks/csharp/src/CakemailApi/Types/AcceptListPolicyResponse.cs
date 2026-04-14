using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record AcceptListPolicyResponse
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("policy_accepted")]
    public bool? PolicyAccepted { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
