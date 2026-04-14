using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SendTestEmail
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public required string Email { get; set; }

    public TestEmailType? Type { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
