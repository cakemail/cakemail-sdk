using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UploadLogoResponse
{
    [JsonPropertyName("logo")]
    public required string Logo { get; set; }

    [JsonPropertyName("object")]
    public string? Object { get; set; }

    [JsonPropertyName("uploaded")]
    public bool? Uploaded { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
