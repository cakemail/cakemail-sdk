using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateSuppressedEmailsExportRequest
{
    public string? Description { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
