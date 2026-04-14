using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ConfirmUserResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("confirmed")]
    public bool? Confirmed { get; set; }

    [JsonPropertyName("data")]
    public required UserFullResponse Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
