using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<CampaignType>))]
public enum CampaignType
{
    [EnumMember(Value = "standard")]
    Standard,

    [EnumMember(Value = "recurring")]
    Recurring,

    [EnumMember(Value = "absplit")]
    Absplit,
}
