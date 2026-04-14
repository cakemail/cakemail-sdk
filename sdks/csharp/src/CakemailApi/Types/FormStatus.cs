using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<FormStatus>))]
public enum FormStatus
{
    [EnumMember(Value = "active")]
    Active,

    [EnumMember(Value = "deleted")]
    Deleted,
}
