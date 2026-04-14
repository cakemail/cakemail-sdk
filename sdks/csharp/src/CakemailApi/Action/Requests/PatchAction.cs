using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchAction
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Locking key, preventing other users from modifying this workflow for a short period.
    /// </summary>
    public string? LockKey { get; set; }

    public string? Name { get; set; }

    public string? ParentId { get; set; }

    public ActionCondition? Condition { get; set; }

    public int? Delay { get; set; }

    public string? Type { get; set; }

    public PatchActionEmailSettings? EmailSettings { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
