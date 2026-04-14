using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PutSystemEmailsResponse
{
    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("updated")]
    public bool? Updated { get; set; }

    [JsonPropertyName("data")]
    public required SystemEmailsTemplates Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
