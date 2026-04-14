using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Action
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Locking key, preventing other users from modifying this workflow for a short period.
    /// </summary>
    public string? LockKey { get; set; }

    public required string Name { get; set; }

    public string? ParentId { get; set; }

    public required ActionCondition Condition { get; set; }

    public required int Delay { get; set; }

    public required string Type { get; set; }

    public ActionEmailSettings? EmailSettings { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
