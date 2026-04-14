using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RenderTransactionalEmailTemplate
{
    public int? AccountId { get; set; }

    public required int ContactId { get; set; }

    public IEnumerable<CustomAttribute>? CustomAttributes { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
