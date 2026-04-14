using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Redirections
{
    /// <summary>
    /// Redirection after Opt In
    /// </summary>
    [JsonPropertyName("after_opt_in")]
    public string? AfterOptIn { get; set; }

    /// <summary>
    /// Redirection after Double Opt In
    /// </summary>
    [JsonPropertyName("after_double_opt_in")]
    public string? AfterDoubleOptIn { get; set; }

    /// <summary>
    /// Redirection after Opt Out
    /// </summary>
    [JsonPropertyName("after_opt_out")]
    public string? AfterOptOut { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
