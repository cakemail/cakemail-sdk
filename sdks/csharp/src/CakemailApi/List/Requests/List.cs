using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record List
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// List Name
    /// </summary>
    public required string Name { get; set; }

    public required Sender DefaultSender { get; set; }

    public Languages? Language { get; set; }

    public Redirections? Redirections { get; set; }

    public Webhook? Webhook { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
