using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TransactionalEmailResponse
{
    /// <summary>
    /// ID of the sent transactional email
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
