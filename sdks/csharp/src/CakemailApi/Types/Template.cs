using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Template
{
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    [JsonPropertyName("custom_attributes")]
    public IEnumerable<TemplateCustomAttributes>? CustomAttributes { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
