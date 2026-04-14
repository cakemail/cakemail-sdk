using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<TaskType>))]
public enum TaskType
{
    [EnumMember(Value = "contactsexport")]
    Contactsexport,

    [EnumMember(Value = "campaignlogexport")]
    Campaignlogexport,

    [EnumMember(Value = "campaignsreportsexport")]
    Campaignsreportsexport,

    [EnumMember(Value = "suppressedemailsexport")]
    Suppressedemailsexport,

    [EnumMember(Value = "listlogsexport")]
    Listlogsexport,

    [EnumMember(Value = "unknown")]
    Unknown,
}
