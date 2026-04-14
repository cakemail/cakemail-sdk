using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<ContentTypeResponse>))]
public enum ContentTypeResponse
{
    [EnumMember(Value = "html")]
    Html,

    [EnumMember(Value = "bee")]
    Bee,

    [EnumMember(Value = "custom")]
    Custom,
}
