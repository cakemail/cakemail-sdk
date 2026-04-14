using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ConfirmAccount
{
    [JsonPropertyName("confirmation")]
    public required string Confirmation { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
