using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListWorkflowsResponse
{
    [JsonPropertyName("pagination")]
    public required Pagination Pagination { get; set; }

    [JsonPropertyName("data")]
    public IEnumerable<WorkflowResponse> Data { get; set; } = new List<WorkflowResponse>();

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
