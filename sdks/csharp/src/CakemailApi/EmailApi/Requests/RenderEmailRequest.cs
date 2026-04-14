using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record RenderEmailRequest
{
    /// <summary>
    /// Render the original submitted content of the email
    /// </summary>
    public bool? AsSubmitted { get; set; }

    /// <summary>
    /// Enable tracking
    /// </summary>
    public bool? Tracking { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
