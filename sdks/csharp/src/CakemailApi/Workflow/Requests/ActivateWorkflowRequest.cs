using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActivateWorkflowRequest
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Locking key, preventing other users from modifying this workflow for a short period.
    /// </summary>
    public string? LockKey { get; set; }

    public string? SenderEmail { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
