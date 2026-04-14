using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<TemplateTypeEnum>))]
public enum TemplateTypeEnum
{
    [EnumMember(Value = "html")]
    Html,

    [EnumMember(Value = "text")]
    Text,

    [EnumMember(Value = "bee")]
    Bee,

    [EnumMember(Value = "custom")]
    Custom,
}
