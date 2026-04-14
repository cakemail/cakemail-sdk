using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<ContactStatus>))]
public enum ContactStatus
{
    [EnumMember(Value = "active")]
    Active,

    [EnumMember(Value = "unsubscribed")]
    Unsubscribed,

    [EnumMember(Value = "deleted")]
    Deleted,
}
