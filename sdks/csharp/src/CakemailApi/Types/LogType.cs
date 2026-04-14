using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<LogType>))]
public enum LogType
{
    [EnumMember(Value = "bounce")]
    Bounce,

    [EnumMember(Value = "clickthru")]
    Clickthru,

    [EnumMember(Value = "sent")]
    Sent,

    [EnumMember(Value = "open")]
    Open,

    [EnumMember(Value = "unsubscribe")]
    Unsubscribe,

    [EnumMember(Value = "resubscribe")]
    Resubscribe,

    [EnumMember(Value = "spam")]
    Spam,

    [EnumMember(Value = "global_unsubscribe")]
    GlobalUnsubscribe,

    [EnumMember(Value = "all")]
    All,
}
