using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RenderTemplateRequest
{
    public int? AccountId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
