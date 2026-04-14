using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<AccountStatus>))]
public enum AccountStatus
{
    [EnumMember(Value = "trial")]
    Trial,

    [EnumMember(Value = "active")]
    Active,

    [EnumMember(Value = "suspended")]
    Suspended,

    [EnumMember(Value = "suspended_by_partner")]
    SuspendedByPartner,

    [EnumMember(Value = "deleted")]
    Deleted,

    [EnumMember(Value = "incomplete")]
    Incomplete,

    [EnumMember(Value = "pending")]
    Pending,
}
