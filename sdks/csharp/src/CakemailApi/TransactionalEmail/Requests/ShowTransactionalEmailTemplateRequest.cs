using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ShowTransactionalEmailTemplateRequest
{
    public int? AccountId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
