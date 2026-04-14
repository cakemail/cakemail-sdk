using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ResetUserPassword
{
    public int? AccountId { get; set; }

    /// <summary>
    /// If true, immediately invalidates the current password, forcing the user to reset
    /// </summary>
    public bool? InvalidateCurrentPassword { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
