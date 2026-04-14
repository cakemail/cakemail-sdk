using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<EncodingResponse>))]
public enum EncodingResponse
{
    [EnumMember(Value = "utf-8")]
    Utf8,

    [EnumMember(Value = "armscii-8")]
    Armscii8,

    [EnumMember(Value = "ascii")]
    Ascii,

    [EnumMember(Value = "big-5")]
    Big5,

    [EnumMember(Value = "cp51932")]
    Cp51932,

    [EnumMember(Value = "cp866")]
    Cp866,

    [EnumMember(Value = "cp936")]
    Cp936,

    [EnumMember(Value = "euc-cn")]
    EucCn,

    [EnumMember(Value = "euc-jp")]
    EucJp,

    [EnumMember(Value = "eucjp-win")]
    EucjpWin,

    [EnumMember(Value = "euc-kr")]
    EucKr,

    [EnumMember(Value = "euc-tw")]
    EucTw,

    [EnumMember(Value = "hz")]
    Hz,

    [EnumMember(Value = "iso-2022-jp")]
    Iso2022Jp,

    [EnumMember(Value = "iso-2022-jp-ms")]
    Iso2022JpMs,

    [EnumMember(Value = "iso-2022-kr")]
    Iso2022Kr,

    [EnumMember(Value = "iso-8859-1")]
    Iso88591,

    [EnumMember(Value = "iso-8859-10")]
    Iso885910,

    [EnumMember(Value = "iso-8859-13")]
    Iso885913,

    [EnumMember(Value = "iso-8859-14")]
    Iso885914,

    [EnumMember(Value = "iso-8859-15")]
    Iso885915,

    [EnumMember(Value = "iso-8859-16")]
    Iso885916,

    [EnumMember(Value = "iso-8859-2")]
    Iso88592,

    [EnumMember(Value = "iso-8859-3")]
    Iso88593,

    [EnumMember(Value = "iso-8859-4")]
    Iso88594,

    [EnumMember(Value = "iso-8859-5")]
    Iso88595,

    [EnumMember(Value = "iso-8859-6")]
    Iso88596,

    [EnumMember(Value = "iso-8859-7")]
    Iso88597,

    [EnumMember(Value = "iso-8859-8")]
    Iso88598,

    [EnumMember(Value = "iso-8859-9")]
    Iso88599,

    [EnumMember(Value = "jis")]
    Jis,

    [EnumMember(Value = "koi8-r")]
    Koi8R,

    [EnumMember(Value = "sjis")]
    Sjis,

    [EnumMember(Value = "sjis-win")]
    SjisWin,

    [EnumMember(Value = "uhc")]
    Uhc,

    [EnumMember(Value = "windows-1251")]
    Windows1251,

    [EnumMember(Value = "windows-1252")]
    Windows1252,

    [EnumMember(Value = "other")]
    Other,
}
