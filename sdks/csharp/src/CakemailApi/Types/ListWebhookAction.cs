using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<ListWebhookAction>))]
public enum ListWebhookAction
{
    [EnumMember(Value = "all")]
    All,

    [EnumMember(Value = "subscribe")]
    Subscribe,

    [EnumMember(Value = "unsubscribe")]
    Unsubscribe,

    [EnumMember(Value = "update")]
    Update,

    [EnumMember(Value = "delete")]
    Delete,

    [EnumMember(Value = "spam")]
    Spam,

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
}
