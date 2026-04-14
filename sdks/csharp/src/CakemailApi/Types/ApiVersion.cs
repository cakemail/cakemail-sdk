using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<ApiVersion>))]
public enum ApiVersion
{
    [EnumMember(Value = "v1")]
    V1,

    [EnumMember(Value = "v2")]
    V2,
}
