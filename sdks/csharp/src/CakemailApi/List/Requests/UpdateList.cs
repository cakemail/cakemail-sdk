using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UpdateList
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public string? Name { get; set; }

    public Sender? DefaultSender { get; set; }

    public Languages? Language { get; set; }

    public Redirections? Redirections { get; set; }

    public Webhook? Webhook { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
