using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record LinkInfoFullResponse
{
    /// <summary>
    /// Identifier of the mailing containing this link
    /// </summary>
    [JsonPropertyName("mailing_id")]
    public required int MailingId { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
