using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<IntervalEnum>))]
public enum IntervalEnum
{
    [EnumMember(Value = "5m")]
    FiveM,

    [EnumMember(Value = "15m")]
    FifteenM,

    [EnumMember(Value = "30m")]
    ThirtyM,

    [EnumMember(Value = "1h")]
    OneH,

    [EnumMember(Value = "1d")]
    OneD,
}
