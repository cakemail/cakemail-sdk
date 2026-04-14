using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<PasswordStrengthRequirement>))]
public enum PasswordStrengthRequirement
{
    [EnumMember(Value = "VERY_WEAK")]
    VeryWeak,

    [EnumMember(Value = "WEAK")]
    Weak,

    [EnumMember(Value = "MODERATE")]
    Moderate,

    [EnumMember(Value = "STRONG")]
    Strong,

    [EnumMember(Value = "VERY_STRONG")]
    VeryStrong,
}
