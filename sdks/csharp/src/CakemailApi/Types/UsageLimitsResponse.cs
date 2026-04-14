using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record UsageLimitsResponse
{
    /// <summary>
    /// Start date of the current billing period (Unix epoch)
    /// </summary>
    [JsonPropertyName("starts_on")]
    public int? StartsOn { get; set; }

    /// <summary>
    /// Maximum number of emails per campaign
    /// </summary>
    [JsonPropertyName("per_campaign")]
    public int? PerCampaign { get; set; }

    /// <summary>
    /// Maximum number of emails per month
    /// </summary>
    [JsonPropertyName("per_month")]
    public int? PerMonth { get; set; }

    /// <summary>
    /// Remaining email sends for the current period
    /// </summary>
    [JsonPropertyName("remaining")]
    public int? Remaining { get; set; }

    /// <summary>
    /// Maximum number of contacts across all lists
    /// </summary>
    [JsonPropertyName("maximum_contacts")]
    public int? MaximumContacts { get; set; }

    /// <summary>
    /// Maximum number of lists (-1 = unlimited)
    /// </summary>
    [JsonPropertyName("lists")]
    public int? Lists { get; set; }

    /// <summary>
    /// Maximum number of users (-1 = unlimited)
    /// </summary>
    [JsonPropertyName("users")]
    public int? Users { get; set; }

    /// <summary>
    /// Maximum number of campaign blueprints (-1 = unlimited)
    /// </summary>
    [JsonPropertyName("campaign_blueprints")]
    public int? CampaignBlueprints { get; set; }

    /// <summary>
    /// Maximum number of automation conditions (-1 = unlimited)
    /// </summary>
    [JsonPropertyName("automation_conditions")]
    public int? AutomationConditions { get; set; }

    /// <summary>
    /// A/B split testing feature enabled
    /// </summary>
    [JsonPropertyName("use_ab_split")]
    public bool? UseAbSplit { get; set; }

    /// <summary>
    /// Automation conditions feature enabled
    /// </summary>
    [JsonPropertyName("use_automation_conditions")]
    public bool? UseAutomationConditions { get; set; }

    /// <summary>
    /// Automations feature enabled
    /// </summary>
    [JsonPropertyName("use_automations")]
    public bool? UseAutomations { get; set; }

    /// <summary>
    /// Custom webhooks in automations enabled
    /// </summary>
    [JsonPropertyName("use_automation_customwebhooks")]
    public bool? UseAutomationCustomwebhooks { get; set; }

    /// <summary>
    /// Behavioral segmentation feature enabled
    /// </summary>
    [JsonPropertyName("use_behavioral_segmentation")]
    public bool? UseBehavioralSegmentation { get; set; }

    /// <summary>
    /// Brand management feature enabled
    /// </summary>
    [JsonPropertyName("use_brand")]
    public bool? UseBrand { get; set; }

    /// <summary>
    /// Campaign blueprints feature enabled
    /// </summary>
    [JsonPropertyName("use_campaign_blueprints")]
    public bool? UseCampaignBlueprints { get; set; }

    /// <summary>
    /// Contact export feature enabled
    /// </summary>
    [JsonPropertyName("use_contact_export")]
    public bool? UseContactExport { get; set; }

    /// <summary>
    /// Custom merge tags feature enabled
    /// </summary>
    [JsonPropertyName("use_custom_merge_tags")]
    public bool? UseCustomMergeTags { get; set; }

    /// <summary>
    /// Transactional Email API feature enabled
    /// </summary>
    [JsonPropertyName("use_email_api")]
    public bool? UseEmailApi { get; set; }

    /// <summary>
    /// HTML editor feature enabled
    /// </summary>
    [JsonPropertyName("use_html_editor")]
    public bool? UseHtmlEditor { get; set; }

    /// <summary>
    /// List redirection feature enabled
    /// </summary>
    [JsonPropertyName("use_list_redirection")]
    public bool? UseListRedirection { get; set; }

    /// <summary>
    /// Smart email resource feature enabled
    /// </summary>
    [JsonPropertyName("use_smart_email_resource")]
    public bool? UseSmartEmailResource { get; set; }

    /// <summary>
    /// Smart blueprint feature enabled
    /// </summary>
    [JsonPropertyName("use_smart_blueprint")]
    public bool? UseSmartBlueprint { get; set; }

    /// <summary>
    /// Tags in automation feature enabled
    /// </summary>
    [JsonPropertyName("use_tags_in_automation")]
    public bool? UseTagsInAutomation { get; set; }

    /// <summary>
    /// Tags feature enabled
    /// </summary>
    [JsonPropertyName("use_tags")]
    public bool? UseTags { get; set; }

    /// <summary>
    /// Reseller logo insertion enabled
    /// </summary>
    [JsonPropertyName("insert_reseller_logo")]
    public bool? InsertResellerLogo { get; set; }

    /// <summary>
    /// Forms feature enabled
    /// </summary>
    [JsonPropertyName("use_forms")]
    public bool? UseForms { get; set; }

    /// <summary>
    /// Popups feature enabled
    /// </summary>
    [JsonPropertyName("use_popups")]
    public bool? UsePopups { get; set; }

    /// <summary>
    /// Pages feature enabled
    /// </summary>
    [JsonPropertyName("use_pages")]
    public bool? UsePages { get; set; }

    /// <summary>
    /// Pages redirection feature enabled
    /// </summary>
    [JsonPropertyName("use_pages_redirection")]
    public bool? UsePagesRedirection { get; set; }

    /// <summary>
    /// AI content generation feature enabled
    /// </summary>
    [JsonPropertyName("use_ai_generation")]
    public bool? UseAiGeneration { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
