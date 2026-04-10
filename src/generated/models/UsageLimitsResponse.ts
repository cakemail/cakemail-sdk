/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type UsageLimitsResponse = {
    /**
     * Start date of the current billing period (Unix epoch)
     */
    starts_on?: number;
    /**
     * Maximum number of emails per campaign
     */
    per_campaign?: number;
    /**
     * Maximum number of emails per month
     */
    per_month?: number;
    /**
     * Remaining email sends for the current period
     */
    remaining?: number;
    /**
     * Maximum number of contacts across all lists
     */
    maximum_contacts?: number;
    /**
     * Maximum number of lists (-1 = unlimited)
     */
    lists?: number;
    /**
     * Maximum number of users (-1 = unlimited)
     */
    users?: number;
    /**
     * Maximum number of campaign blueprints (-1 = unlimited)
     */
    campaign_blueprints?: number;
    /**
     * Maximum number of automation conditions (-1 = unlimited)
     */
    automation_conditions?: number;
    /**
     * A/B split testing feature enabled
     */
    use_ab_split?: boolean;
    /**
     * Automation conditions feature enabled
     */
    use_automation_conditions?: boolean;
    /**
     * Automations feature enabled
     */
    use_automations?: boolean;
    /**
     * Custom webhooks in automations enabled
     */
    use_automation_customwebhooks?: boolean;
    /**
     * Behavioral segmentation feature enabled
     */
    use_behavioral_segmentation?: boolean;
    /**
     * Brand management feature enabled
     */
    use_brand?: boolean;
    /**
     * Campaign blueprints feature enabled
     */
    use_campaign_blueprints?: boolean;
    /**
     * Contact export feature enabled
     */
    use_contact_export?: boolean;
    /**
     * Custom merge tags feature enabled
     */
    use_custom_merge_tags?: boolean;
    /**
     * Transactional Email API feature enabled
     */
    use_email_api?: boolean;
    /**
     * HTML editor feature enabled
     */
    use_html_editor?: boolean;
    /**
     * List redirection feature enabled
     */
    use_list_redirection?: boolean;
    /**
     * Smart email resource feature enabled
     */
    use_smart_email_resource?: boolean;
    /**
     * Smart blueprint feature enabled
     */
    use_smart_blueprint?: boolean;
    /**
     * Tags in automation feature enabled
     */
    use_tags_in_automation?: boolean;
    /**
     * Tags feature enabled
     */
    use_tags?: boolean;
    /**
     * Reseller logo insertion enabled
     */
    insert_reseller_logo?: boolean;
    /**
     * Forms feature enabled
     */
    use_forms?: boolean;
    /**
     * Popups feature enabled
     */
    use_popups?: boolean;
    /**
     * Pages feature enabled
     */
    use_pages?: boolean;
    /**
     * Pages redirection feature enabled
     */
    use_pages_redirection?: boolean;
    /**
     * AI content generation feature enabled
     */
    use_ai_generation?: boolean;
};

