using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record BodySubmitForm
{
    [JsonPropertyName("email")]
    public required string Email { get; set; }

    [JsonPropertyName("language")]
    public Languages? Language { get; set; }

    [JsonPropertyName("g-recaptcha-response")]
    public string? GRecaptchaResponse { get; set; }

    [JsonPropertyName("interests")]
    public object? Interests { get; set; }

    [JsonPropertyName("tags")]
    public object? Tags { get; set; }

    [JsonPropertyName("custom_attributes")]
    public object? CustomAttributes { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
