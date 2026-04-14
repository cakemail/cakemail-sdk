using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<CustomAttributeType>))]
public enum CustomAttributeType
{
    [EnumMember(Value = "text")]
    Text,

    [EnumMember(Value = "mediumtext")]
    Mediumtext,

    [EnumMember(Value = "integer")]
    Integer,

    [EnumMember(Value = "timestamp")]
    Timestamp,

    [EnumMember(Value = "datetime")]
    Datetime,
}
