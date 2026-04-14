using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetSelfAccountStatsRequest
{
    public int? StartTime { get; set; }

    public int? EndTime { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
