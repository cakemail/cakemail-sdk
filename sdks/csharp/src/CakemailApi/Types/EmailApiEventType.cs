using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<EmailApiEventType>))]
public enum EmailApiEventType
{
    [EnumMember(Value = "submitted")]
    Submitted,

    [EnumMember(Value = "processing")]
    Processing,

    [EnumMember(Value = "click")]
    Click,

    [EnumMember(Value = "open")]
    Open,

    [EnumMember(Value = "bounce")]
    Bounce,

    [EnumMember(Value = "spam")]
    Spam,

    [EnumMember(Value = "unsubscribe")]
    Unsubscribe,

    [EnumMember(Value = "unsubscribe_reason")]
    UnsubscribeReason,

    [EnumMember(Value = "global_unsubscribe")]
    GlobalUnsubscribe,

    [EnumMember(Value = "global_unsubscribe_reason")]
    GlobalUnsubscribeReason,

    [EnumMember(Value = "delivered")]
    Delivered,

    [EnumMember(Value = "rejected")]
    Rejected,

    [EnumMember(Value = "queued")]
    Queued,

    [EnumMember(Value = "error")]
    Error,

    [EnumMember(Value = "other")]
    Other,
}
