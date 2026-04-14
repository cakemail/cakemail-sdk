using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record SendTransactionalEmailRequest
{
    public int? AccountId { get; set; }

    public required OneOf<
        SendTransactionalEmailToContactId,
        SendTransactionalEmailToAddress
    > Body { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
