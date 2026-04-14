using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SystemEmailTemplate
{
    [JsonPropertyName("language")]
    public required Languages Language { get; set; }

    [JsonPropertyName("template")]
    public Template? Template { get; set; }

    [JsonPropertyName("sender")]
    public Sender? Sender { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
