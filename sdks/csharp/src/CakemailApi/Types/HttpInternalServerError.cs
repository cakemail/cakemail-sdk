using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record HttpInternalServerError
{
    [JsonPropertyName("detail")]
    public IEnumerable<InternalServerErrorMessage> Detail { get; set; } =
        new List<InternalServerErrorMessage>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
