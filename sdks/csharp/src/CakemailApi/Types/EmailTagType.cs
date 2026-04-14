using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<EmailTagType>))]
public enum EmailTagType
{
    [EnumMember(Value = "emails")]
    Emails,

    [EnumMember(Value = "events")]
    Events,
}
