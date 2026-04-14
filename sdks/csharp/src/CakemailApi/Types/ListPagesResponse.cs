using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListPagesResponse
{
    /// <summary>
    /// Hosted opt-in confirmation page URL
    /// </summary>
    [JsonPropertyName("opt_in")]
    public string? OptIn { get; set; }

    /// <summary>
    /// Hosted opt-out confirmation page URL
    /// </summary>
    [JsonPropertyName("opt_out")]
    public string? OptOut { get; set; }

    /// <summary>
    /// Hosted subscribe page URL
    /// </summary>
    [JsonPropertyName("subscribe")]
    public string? Subscribe { get; set; }

    /// <summary>
    /// Hosted unsubscribe page URL
    /// </summary>
    [JsonPropertyName("unsubscribe")]
    public string? Unsubscribe { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
