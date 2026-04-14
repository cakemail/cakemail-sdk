using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record PatchForm
{
    /// <summary>
    /// Name of the form
    /// </summary>
    [JsonPropertyName("name")]
    public string? Name { get; set; }

    /// <summary>
    /// Publication status of the form
    /// </summary>
    [JsonPropertyName("status")]
    public FormStatus? Status { get; set; }

    /// <summary>
    /// HTML content of the form
    /// </summary>
    [JsonPropertyName("content")]
    public FormContent? Content { get; set; }

    /// <summary>
    /// Post-action redirect URLs
    /// </summary>
    [JsonPropertyName("redirections")]
    public FormRedirections? Redirections { get; set; }

    /// <summary>
    /// ID of the contact list to subscribe to
    /// </summary>
    [JsonPropertyName("list_id")]
    public int? ListId { get; set; }

    /// <summary>
    /// Language of the form
    /// </summary>
    [JsonPropertyName("language")]
    public Languages? Language { get; set; }

    /// <summary>
    /// Whether to use double opt-in
    /// </summary>
    [JsonPropertyName("double_opt_in")]
    public bool? DoubleOptIn { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
