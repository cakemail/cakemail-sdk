using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<DoubleOptIn>))]
public enum DoubleOptIn
{
    [EnumMember(Value = "true")]
    True,

    [EnumMember(Value = "false")]
    False,

    [EnumMember(Value = "new")]
    New,

    [EnumMember(Value = "not_active")]
    NotActive,
}
