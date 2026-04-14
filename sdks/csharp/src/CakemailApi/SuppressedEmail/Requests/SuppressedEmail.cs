using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record SuppressedEmail
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Full email, a local part wildcard or a domain wildcard.  Examples: *@hotmail.com, john@*, john@hotmail.com
    /// </summary>
    public required string Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
