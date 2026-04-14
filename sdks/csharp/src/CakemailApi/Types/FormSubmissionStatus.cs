using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<FormSubmissionStatus>))]
public enum FormSubmissionStatus
{
    [EnumMember(Value = "pending")]
    Pending,

    [EnumMember(Value = "processed")]
    Processed,
}
