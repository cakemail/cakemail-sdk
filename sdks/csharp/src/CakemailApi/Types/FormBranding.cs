using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<FormBranding>))]
public enum FormBranding
{
    [EnumMember(Value = "smart")]
    Smart,

    [EnumMember(Value = "basic")]
    Basic,
}
