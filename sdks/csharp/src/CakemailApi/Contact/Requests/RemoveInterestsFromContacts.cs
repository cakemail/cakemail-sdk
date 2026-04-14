using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RemoveInterestsFromContacts
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public IEnumerable<string> Interests { get; set; } = new List<string>();

    public IEnumerable<int>? ContactIds { get; set; }

    public string? Query { get; set; }

    public string? Fiql { get; set; }

    public object? Json { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
