using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<LogTypeV2>))]
public enum LogTypeV2
{
    [EnumMember(Value = "all")]
    All,

    [EnumMember(Value = "submitted")]
    Submitted,

    [EnumMember(Value = "rejected")]
    Rejected,

    [EnumMember(Value = "error")]
    Error,

    [EnumMember(Value = "queued")]
    Queued,

    [EnumMember(Value = "delivered")]
    Delivered,

    [EnumMember(Value = "open")]
    Open,

    [EnumMember(Value = "click")]
    Click,

    [EnumMember(Value = "bounce")]
    Bounce,

    [EnumMember(Value = "unsubscribe")]
    Unsubscribe,

    [EnumMember(Value = "global_unsubscribe")]
    GlobalUnsubscribe,

    [EnumMember(Value = "spam")]
    Spam,
}
