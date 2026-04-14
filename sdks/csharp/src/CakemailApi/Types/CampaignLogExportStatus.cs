using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<CampaignLogExportStatus>))]
public enum CampaignLogExportStatus
{
    [EnumMember(Value = "pending")]
    Pending,

    [EnumMember(Value = "ready")]
    Ready,

    [EnumMember(Value = "deleted")]
    Deleted,

    [EnumMember(Value = "failed")]
    Failed,
}
