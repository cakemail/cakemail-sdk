using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchTemplate
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Name of the template
    /// </summary>
    public string? Name { get; set; }

    /// <summary>
    /// Description of the template
    /// </summary>
    public string? Description { get; set; }

    /// <summary>
    /// Content of the template
    /// </summary>
    public PatchTemplateContent? Content { get; set; }

    /// <summary>
    /// Tags to categorize the template
    /// </summary>
    public IEnumerable<string>? Tags { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
