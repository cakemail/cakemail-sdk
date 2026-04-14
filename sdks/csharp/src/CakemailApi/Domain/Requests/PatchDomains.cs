using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchDomains
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Custom domain configuration
    /// </summary>
    public required Domains Domains { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
