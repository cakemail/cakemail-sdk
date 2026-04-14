using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RelayGroupId
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("description")]
    public string? Description { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
