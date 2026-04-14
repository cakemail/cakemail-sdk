using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<ContentType>))]
public enum ContentType
{
    [EnumMember(Value = "custom")]
    Custom,

    [EnumMember(Value = "html")]
    Html,

    [EnumMember(Value = "bee")]
    Bee,
}
