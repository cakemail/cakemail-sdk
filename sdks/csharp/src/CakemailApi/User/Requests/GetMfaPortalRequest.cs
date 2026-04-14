using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetMfaPortalRequest
{
    public string? ReturnUrl { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
