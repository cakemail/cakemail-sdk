using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record Address
{
    /// <summary>
    /// Primary street address
    /// </summary>
    [JsonPropertyName("address1")]
    public required string Address1 { get; set; }

    /// <summary>
    /// Secondary address line (suite, unit, etc.)
    /// </summary>
    [JsonPropertyName("address2")]
    public string? Address2 { get; set; }

    /// <summary>
    /// City name
    /// </summary>
    [JsonPropertyName("city")]
    public string? City { get; set; }

    /// <summary>
    /// Country name or code
    /// </summary>
    [JsonPropertyName("country")]
    public required string Country { get; set; }

    /// <summary>
    /// Province, state, or region
    /// </summary>
    [JsonPropertyName("province")]
    public string? Province { get; set; }

    /// <summary>
    /// Postal or ZIP code
    /// </summary>
    [JsonPropertyName("postal_code")]
    public string? PostalCode { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
