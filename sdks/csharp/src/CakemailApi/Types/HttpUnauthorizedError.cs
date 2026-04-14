using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record HttpUnauthorizedError
{
    [JsonPropertyName("detail")]
    public IEnumerable<UnauthorizedMessage> Detail { get; set; } = new List<UnauthorizedMessage>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
