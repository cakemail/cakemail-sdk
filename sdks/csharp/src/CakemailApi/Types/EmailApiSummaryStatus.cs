using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<EmailApiSummaryStatus>))]
public enum EmailApiSummaryStatus
{
    [EnumMember(Value = "submitted")]
    Submitted,

    [EnumMember(Value = "delivered")]
    Delivered,

    [EnumMember(Value = "queued")]
    Queued,

    [EnumMember(Value = "rejected")]
    Rejected,

    [EnumMember(Value = "error")]
    Error,

    [EnumMember(Value = "bounced")]
    Bounced,

    [EnumMember(Value = "spam")]
    Spam,

    [EnumMember(Value = "unsubscribed")]
    Unsubscribed,

    [EnumMember(Value = "global_unsubscribed")]
    GlobalUnsubscribed,

    [EnumMember(Value = "other")]
    Other,
}
