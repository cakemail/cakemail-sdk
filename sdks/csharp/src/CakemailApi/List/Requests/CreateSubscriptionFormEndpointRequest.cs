using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record CreateSubscriptionFormEndpointRequest
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// domain name hosting the form
    /// </summary>
    public string? Domain { get; set; }

    /// <summary>
    /// Name of the form
    /// </summary>
    public string? Name { get; set; }

    /// <summary>
    /// Whether to use double opt in
    /// </summary>
    public bool? DoubleOptIn { get; set; }

    /// <summary>
    /// Google reCaptcha secret key
    /// </summary>
    public string? Secret { get; set; }

    /// <summary>
    /// Instead of the usual API reply, redirect to this URL when submitting the form.
    /// </summary>
    public string? PostRedirectUrl { get; set; }

    /// <summary>
    /// Redirect to this URL after the double opt in callback.
    /// </summary>
    public string? DoubleOptInRedirectUrl { get; set; }

    /// <summary>
    /// Whether to process the form submission asynchronously.
    /// </summary>
    public bool? AsyncProcessing { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
