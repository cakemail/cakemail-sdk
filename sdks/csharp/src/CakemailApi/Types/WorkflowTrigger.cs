using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<WorkflowTrigger>))]
public enum WorkflowTrigger
{
    [EnumMember(Value = "subscribed")]
    Subscribed,

    [EnumMember(Value = "unsubscribed")]
    Unsubscribed,

    [EnumMember(Value = "manual")]
    Manual,
}
