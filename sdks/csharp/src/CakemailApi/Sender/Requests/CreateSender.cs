using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateSender
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Display name of the sender
    /// </summary>
    public required string Name { get; set; }

    /// <summary>
    /// Email address of the sender
    /// </summary>
    public required string Email { get; set; }

    /// <summary>
    /// Language for sender-related communications
    /// </summary>
    public Languages? Language { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
