using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RefreshTokenRequest
{
    public ApiVersion? Version { get; set; }

    public required BodyRefreshToken Body { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
