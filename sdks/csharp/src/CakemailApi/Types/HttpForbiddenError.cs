using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record HttpForbiddenError
{
    [JsonPropertyName("detail")]
    public IEnumerable<ForbiddenMessage> Detail { get; set; } = new List<ForbiddenMessage>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
