using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<RateLimitPeriod>))]
public enum RateLimitPeriod
{
    [EnumMember(Value = "second")]
    Second,

    [EnumMember(Value = "minute")]
    Minute,
}
