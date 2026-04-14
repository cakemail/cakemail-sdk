using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<CampaignStatus>))]
public enum CampaignStatus
{
    [EnumMember(Value = "active")]
    Active,

    [EnumMember(Value = "delivering")]
    Delivering,

    [EnumMember(Value = "delivered")]
    Delivered,

    [EnumMember(Value = "archived")]
    Archived,

    [EnumMember(Value = "deleted")]
    Deleted,

    [EnumMember(Value = "incomplete")]
    Incomplete,

    [EnumMember(Value = "scheduled")]
    Scheduled,
}
