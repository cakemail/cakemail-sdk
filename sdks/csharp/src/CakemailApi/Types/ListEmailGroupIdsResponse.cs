using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListEmailGroupIdsResponse
{
    /// <summary>
    /// Pagination details
    /// </summary>
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    /// <summary>
    /// List of email group ids
    /// </summary>
    [JsonPropertyName("data")]
    public IEnumerable<EmailGroupId> Data { get; set; } = new List<EmailGroupId>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
