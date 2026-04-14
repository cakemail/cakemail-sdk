using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<DeviceFamilyEnum>))]
public enum DeviceFamilyEnum
{
    [EnumMember(Value = "pc")]
    Pc,

    [EnumMember(Value = "mobile")]
    Mobile,

    [EnumMember(Value = "tablet")]
    Tablet,
}
