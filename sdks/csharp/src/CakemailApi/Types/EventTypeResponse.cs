using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<EventTypeResponse>))]
public enum EventTypeResponse
{
    [EnumMember(Value = "clickthru")]
    Clickthru,

    [EnumMember(Value = "click")]
    Click,

    [EnumMember(Value = "open")]
    Open,

    [EnumMember(Value = "bounce")]
    Bounce,

    [EnumMember(Value = "bounce_ac")]
    BounceAc,

    [EnumMember(Value = "bounce_cr")]
    BounceCr,

    [EnumMember(Value = "bounce_df")]
    BounceDf,

    [EnumMember(Value = "bounce_fm")]
    BounceFm,

    [EnumMember(Value = "bounce_hb")]
    BounceHb,

    [EnumMember(Value = "bounce_mb")]
    BounceMb,

    [EnumMember(Value = "bounce_sb")]
    BounceSb,

    [EnumMember(Value = "bounce_tr")]
    BounceTr,

    [EnumMember(Value = "bounce_ar")]
    BounceAr,

    [EnumMember(Value = "forward")]
    Forward,

    [EnumMember(Value = "skipped")]
    Skipped,

    [EnumMember(Value = "spam")]
    Spam,

    [EnumMember(Value = "subscribe")]
    Subscribe,

    [EnumMember(Value = "unsubscribe")]
    Unsubscribe,

    [EnumMember(Value = "view")]
    View,

    [EnumMember(Value = "share")]
    Share,

    [EnumMember(Value = "in_queue")]
    InQueue,

    [EnumMember(Value = "generating")]
    Generating,

    [EnumMember(Value = "received")]
    Received,

    [EnumMember(Value = "sent")]
    Sent,

    [EnumMember(Value = "schedule")]
    Schedule,

    [EnumMember(Value = "update")]
    Update,

    [EnumMember(Value = "global_unsubscribe")]
    GlobalUnsubscribe,

    [EnumMember(Value = "unsub_reason")]
    UnsubReason,

    [EnumMember(Value = "other")]
    Other,

    [EnumMember(Value = "auto_responder")]
    AutoResponder,
}
