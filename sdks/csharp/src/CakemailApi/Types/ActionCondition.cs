using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<ActionCondition>))]
public enum ActionCondition
{
    [EnumMember(Value = "opened")]
    Opened,

    [EnumMember(Value = "not_opened")]
    NotOpened,

    [EnumMember(Value = "clicked")]
    Clicked,

    [EnumMember(Value = "not_clicked")]
    NotClicked,

    [EnumMember(Value = "none")]
    None,
}
