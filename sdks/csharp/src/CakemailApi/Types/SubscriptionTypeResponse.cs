using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<SubscriptionTypeResponse>))]
public enum SubscriptionTypeResponse
{
    [EnumMember(Value = "resubscribe")]
    Resubscribe,

    [EnumMember(Value = "subscription_confirmation")]
    SubscriptionConfirmation,
}
