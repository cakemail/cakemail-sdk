using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<EmailApiSummaryEngagementEnum>))]
public enum EmailApiSummaryEngagementEnum
{
    [EnumMember(Value = "click")]
    Click,

    [EnumMember(Value = "open")]
    Open,

    [EnumMember(Value = "none")]
    None,

    [EnumMember(Value = "open_not_click")]
    OpenNotClick,
}
