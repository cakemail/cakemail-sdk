using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record ConvertAccount
{
    /// <summary>
    /// Migrate the account owner from the original account to the Organization.
    /// </summary>
    [JsonPropertyName("migrate_owner")]
    public bool? MigrateOwner { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
