using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record FormRedirections
{
    /// <summary>
    /// URL to redirect to after opt-in
    /// </summary>
    [JsonPropertyName("after_opt_in")]
    public string? AfterOptIn { get; set; }

    /// <summary>
    /// URL to redirect to after double opt-in confirmation
    /// </summary>
    [JsonPropertyName("after_double_opt_in")]
    public string? AfterDoubleOptIn { get; set; }

    /// <summary>
    /// URL to redirect to after opt-out
    /// </summary>
    [JsonPropertyName("after_opt_out")]
    public string? AfterOptOut { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
