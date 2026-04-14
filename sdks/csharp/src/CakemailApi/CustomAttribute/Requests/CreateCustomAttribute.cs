using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateCustomAttribute
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Cannot be one of the reserved terms: id, email, status, registered, bounce_type, bounce_count, tags, _tags
    /// </summary>
    public required string Name { get; set; }

    public required CustomAttributeType Type { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
