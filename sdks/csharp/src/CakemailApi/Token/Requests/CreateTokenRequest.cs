using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateTokenRequest
{
    public ApiVersion? Version { get; set; }

    public required BodyCreateToken Body { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
