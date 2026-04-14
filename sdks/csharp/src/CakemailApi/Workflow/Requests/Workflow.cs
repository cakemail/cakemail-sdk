using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Workflow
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

    public string? Goal { get; set; }

    public string? Description { get; set; }

    public WorkflowTrigger? Trigger { get; set; }

    public required WorkflowAudience Audience { get; set; }

    public WorkflowFromBlueprint? Blueprint { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
