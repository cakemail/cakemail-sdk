using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<SubmitEmailApiStatus>))]
public enum SubmitEmailApiStatus
{
    [EnumMember(Value = "queued")]
    Queued,

    [EnumMember(Value = "rejected")]
    Rejected,

    [EnumMember(Value = "error")]
    Error,
}
