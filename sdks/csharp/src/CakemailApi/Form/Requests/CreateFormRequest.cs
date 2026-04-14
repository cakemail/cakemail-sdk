using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public record CreateFormRequest
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Form data - use 'type': 'basic' for basic forms or 'type': 'enhanced' for enhanced forms
    /// </summary>
    public required OneOf<CreateForm, CreateEnhancedForm> Body { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
