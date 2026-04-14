using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<PasswordGrantType>))]
public enum PasswordGrantType
{
    [EnumMember(Value = "password")]
    Password,

    [EnumMember(Value = "refresh_token")]
    RefreshToken,
}
