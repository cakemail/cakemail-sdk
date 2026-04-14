using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RenderActionRequest
{
    public int? ContactId { get; set; }

    public int? AccountId { get; set; }

    /// <summary>
    /// Locking key, preventing other users from modifying this workflow for a short period.
    /// </summary>
    public string? LockKey { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
