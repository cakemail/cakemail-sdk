using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<TaskStatus>))]
public enum TaskStatus
{
    [EnumMember(Value = "pending")]
    Pending,

    [EnumMember(Value = "ready")]
    Ready,

    [EnumMember(Value = "error")]
    Error,

    [EnumMember(Value = "deleted")]
    Deleted,
}
