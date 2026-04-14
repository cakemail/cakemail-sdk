using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<TestEmailType>))]
public enum TestEmailType
{
    [EnumMember(Value = "merged")]
    Merged,

    [EnumMember(Value = "separated")]
    Separated,
}
