using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ListMfaRequest
{
    public int? Page { get; set; }

    public int? PerPage { get; set; }

    /// <summary>
    /// Include count in the response
    /// </summary>
    public bool? WithCount { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
