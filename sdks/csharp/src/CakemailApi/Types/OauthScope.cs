using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<OauthScope>))]
public enum OauthScope
{
    [EnumMember(Value = "user")]
    User,

    [EnumMember(Value = "admin")]
    Admin,

    [EnumMember(Value = "internal")]
    Internal,

    [EnumMember(Value = "email_api")]
    EmailApi,
}
