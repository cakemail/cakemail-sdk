using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<AttachmentType>))]
public enum AttachmentType
{
    [EnumMember(Value = "csv")]
    Csv,

    [EnumMember(Value = "doc")]
    Doc,

    [EnumMember(Value = "docx")]
    Docx,

    [EnumMember(Value = "calendar")]
    Calendar,

    [EnumMember(Value = "jpeg")]
    Jpeg,

    [EnumMember(Value = "pdf")]
    Pdf,

    [EnumMember(Value = "png")]
    Png,

    [EnumMember(Value = "xls")]
    Xls,

    [EnumMember(Value = "xlsx")]
    Xlsx,
}
