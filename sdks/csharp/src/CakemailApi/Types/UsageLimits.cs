using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UsageLimits
{
    /// <summary>
    /// Billing cycle start timestamp
    /// </summary>
    [JsonPropertyName("starts_on")]
    public int? StartsOn { get; set; }

    /// <summary>
    /// Max emails per campaign
    /// </summary>
    [JsonPropertyName("per_campaign")]
    public int? PerCampaign { get; set; }

    /// <summary>
    /// Max emails per month
    /// </summary>
    [JsonPropertyName("per_month")]
    public int? PerMonth { get; set; }

    /// <summary>
    /// Max number of contacts
    /// </summary>
    [JsonPropertyName("maximum_contacts")]
    public int? MaximumContacts { get; set; }

    /// <summary>
    /// Max number of lists (-1 for unlimited)
    /// </summary>
    [JsonPropertyName("lists")]
    public int? Lists { get; set; }

    /// <summary>
    /// Max number of users (-1 for unlimited)
    /// </summary>
    [JsonPropertyName("users")]
    public int? Users { get; set; }

    /// <summary>
    /// Max number of campaign blueprints (-1 for unlimited)
    /// </summary>
    [JsonPropertyName("campaign_blueprints")]
    public int? CampaignBlueprints { get; set; }

    /// <summary>
    /// Max number of automation conditions (-1 for unlimited)
    /// </summary>
    [JsonPropertyName("automation_conditions")]
    public int? AutomationConditions { get; set; }

    /// <summary>
    /// Enable campaign blueprints
    /// </summary>
    [JsonPropertyName("use_campaign_blueprints")]
    public bool? UseCampaignBlueprints { get; set; }

    /// <summary>
    /// Enable automation conditions
    /// </summary>
    [JsonPropertyName("use_automation_conditions")]
    public bool? UseAutomationConditions { get; set; }

    /// <summary>
    /// Enable automations
    /// </summary>
    [JsonPropertyName("use_automations")]
    public bool? UseAutomations { get; set; }

    /// <summary>
    /// Enable custom webhooks in automations
    /// </summary>
    [JsonPropertyName("use_automation_customwebhooks")]
    public bool? UseAutomationCustomwebhooks { get; set; }

    /// <summary>
    /// Enable HTML editor
    /// </summary>
    [JsonPropertyName("use_html_editor")]
    public bool? UseHtmlEditor { get; set; }

    /// <summary>
    /// Enable contact export
    /// </summary>
    [JsonPropertyName("use_contact_export")]
    public bool? UseContactExport { get; set; }

    /// <summary>
    /// Enable custom merge tags
    /// </summary>
    [JsonPropertyName("use_custom_merge_tags")]
    public bool? UseCustomMergeTags { get; set; }

    /// <summary>
    /// Enable list redirection
    /// </summary>
    [JsonPropertyName("use_list_redirection")]
    public bool? UseListRedirection { get; set; }

    /// <summary>
    /// Enable behavioral segmentation
    /// </summary>
    [JsonPropertyName("use_behavioral_segmentation")]
    public bool? UseBehavioralSegmentation { get; set; }

    /// <summary>
    /// Enable A/B split testing
    /// </summary>
    [JsonPropertyName("use_ab_split")]
    public bool? UseAbSplit { get; set; }

    /// <summary>
    /// Enable smart email resource
    /// </summary>
    [JsonPropertyName("use_smart_email_resource")]
    public bool? UseSmartEmailResource { get; set; }

    /// <summary>
    /// Enable smart blueprints
    /// </summary>
    [JsonPropertyName("use_smart_blueprint")]
    public bool? UseSmartBlueprint { get; set; }

    /// <summary>
    /// Enable brand management
    /// </summary>
    [JsonPropertyName("use_brand")]
    public bool? UseBrand { get; set; }

    /// <summary>
    /// Enable transactional email API
    /// </summary>
    [JsonPropertyName("use_email_api")]
    public bool? UseEmailApi { get; set; }

    /// <summary>
    /// Insert reseller logo in emails
    /// </summary>
    [JsonPropertyName("insert_reseller_logo")]
    public bool? InsertResellerLogo { get; set; }

    /// <summary>
    /// Enable tags in automations
    /// </summary>
    [JsonPropertyName("use_tags_in_automation")]
    public bool? UseTagsInAutomation { get; set; }

    /// <summary>
    /// Enable tags
    /// </summary>
    [JsonPropertyName("use_tags")]
    public bool? UseTags { get; set; }

    /// <summary>
    /// Enable forms
    /// </summary>
    [JsonPropertyName("use_forms")]
    public bool? UseForms { get; set; }

    /// <summary>
    /// Enable popups
    /// </summary>
    [JsonPropertyName("use_popups")]
    public bool? UsePopups { get; set; }

    /// <summary>
    /// Enable pages
    /// </summary>
    [JsonPropertyName("use_pages")]
    public bool? UsePages { get; set; }

    /// <summary>
    /// Enable page redirection
    /// </summary>
    [JsonPropertyName("use_pages_redirection")]
    public bool? UsePagesRedirection { get; set; }

    /// <summary>
    /// Enable AI content generation
    /// </summary>
    [JsonPropertyName("use_ai_generation")]
    public bool? UseAiGeneration { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
