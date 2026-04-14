using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SystemEmailsResponse
{
    [JsonPropertyName("data")]
    public required SystemEmailsTemplates Data { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
