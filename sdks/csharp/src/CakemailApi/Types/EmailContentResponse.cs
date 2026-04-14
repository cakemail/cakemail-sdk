using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailContentResponse
{
    /// <summary>
    /// Email subject line
    /// </summary>
    [JsonPropertyName("subject")]
    public string? Subject { get; set; }

    /// <summary>
    /// ID of the template used for the email
    /// </summary>
    [JsonPropertyName("template_id")]
    public int? TemplateId { get; set; }

    /// <summary>
    /// Custom attributes for merge tags
    /// </summary>
    [JsonPropertyName("custom_attributes")]
    public IEnumerable<CustomAttributeResp>? CustomAttributes { get; set; }

    /// <summary>
    /// Content type of the email
    /// </summary>
    [JsonPropertyName("type")]
    public SubmitEmailType? Type { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
