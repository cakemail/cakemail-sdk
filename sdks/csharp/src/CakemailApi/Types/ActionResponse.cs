using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ActionResponse
{
    [JsonPropertyName("id")]
    public required string Id { get; set; }

    [JsonPropertyName("created_on")]
    public int? CreatedOn { get; set; }

    [JsonPropertyName("updated_on")]
    public int? UpdatedOn { get; set; }

    [JsonPropertyName("name")]
    public required string Name { get; set; }

    [JsonPropertyName("parent_id")]
    public string? ParentId { get; set; }

    [JsonPropertyName("condition")]
    public required ActionCondition Condition { get; set; }

    [JsonPropertyName("delay")]
    public required int Delay { get; set; }

    [JsonPropertyName("type")]
    public required string Type { get; set; }

    [JsonPropertyName("email_settings")]
    public ActionEmailSettings? EmailSettings { get; set; }

    [JsonPropertyName("thumbnail_url")]
    public required string ThumbnailUrl { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
