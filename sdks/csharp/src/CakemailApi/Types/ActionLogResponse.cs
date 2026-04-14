using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionLogResponse
{
    [JsonPropertyName("id")]
    public int? Id { get; set; }

    [JsonPropertyName("contact_id")]
    public required int ContactId { get; set; }

    [JsonPropertyName("email")]
    public string? Email { get; set; }

    [JsonPropertyName("type")]
    public EventTypeResponse? Type { get; set; }

    [JsonPropertyName("timestamp")]
    public int? Timestamp { get; set; }

    [JsonPropertyName("occurrences")]
    public required int Occurrences { get; set; }

    [JsonPropertyName("user_agent")]
    public UserInfo? UserAgent { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
