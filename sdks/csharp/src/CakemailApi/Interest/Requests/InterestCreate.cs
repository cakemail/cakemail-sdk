using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record InterestCreate
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public required string Name { get; set; }

    public string? Alias { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
