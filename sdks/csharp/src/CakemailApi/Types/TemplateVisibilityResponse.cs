using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record TemplateVisibilityResponse
{
    [JsonPropertyName("account_id")]
    public required int AccountId { get; set; }

    [JsonPropertyName("visible")]
    public required bool Visible { get; set; }

    [JsonPropertyName("company_name")]
    public string? CompanyName { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
