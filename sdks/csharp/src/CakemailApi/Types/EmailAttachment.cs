using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record EmailAttachment
{
    /// <summary>
    /// File name
    /// </summary>
    [JsonPropertyName("filename")]
    public required string Filename { get; set; }

    /// <summary>
    /// Content Type
    /// </summary>
    [JsonPropertyName("type")]
    public required AttachmentType Type { get; set; }

    /// <summary>
    /// Base64-encoded attachment content
    /// </summary>
    [JsonPropertyName("content")]
    public required string Content { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
