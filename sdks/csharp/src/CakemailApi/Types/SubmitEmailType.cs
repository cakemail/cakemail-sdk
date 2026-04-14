using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<SubmitEmailType>))]
public enum SubmitEmailType
{
    [EnumMember(Value = "marketing")]
    Marketing,

    [EnumMember(Value = "transactional")]
    Transactional,
}
