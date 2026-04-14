using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UploadLogo
{
    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    /// <summary>
    /// Data URI scheme, base64 encoded
    /// </summary>
    public required string File { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
