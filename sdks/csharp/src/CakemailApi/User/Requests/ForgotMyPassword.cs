using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ForgotMyPassword
{
    public int? AccountId { get; set; }

    public Languages? Language { get; set; }

    /// <summary>
    /// Email address of the user requesting a password reset
    /// </summary>
    public required string Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
