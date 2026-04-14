using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResetPasswordResponse
{
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("reset_link_sent")]
    public bool? ResetLinkSent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
