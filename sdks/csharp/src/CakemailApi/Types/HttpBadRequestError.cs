using System.Text.Json.Serialization;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record HttpBadRequestError
{
    [JsonPropertyName("detail")]
    public IEnumerable<
        OneOf<BadRequestMessageWithContext, BadRequestMessage>
    > Detail { get; set; } = new List<OneOf<BadRequestMessageWithContext, BadRequestMessage>>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
