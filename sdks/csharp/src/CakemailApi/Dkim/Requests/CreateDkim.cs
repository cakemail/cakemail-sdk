using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateDkim
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public string? Selector { get; set; }

    public required string Domain { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
