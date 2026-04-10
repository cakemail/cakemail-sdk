/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
export type UsageLimits = {
    /**
     * Billing cycle start timestamp
     */
    starts_on?: number;
    /**
     * Max emails per campaign
     */
    per_campaign?: number;
    /**
     * Max emails per month
     */
    per_month?: number;
    /**
     * Max number of contacts
     */
    maximum_contacts?: number;
    /**
     * Max number of lists (-1 for unlimited)
     */
    lists?: number;
    /**
     * Max number of users (-1 for unlimited)
     */
    users?: number;
    /**
     * Max number of campaign blueprints (-1 for unlimited)
     */
    campaign_blueprints?: number;
    /**
     * Max number of automation conditions (-1 for unlimited)
     */
    automation_conditions?: number;
    /**
     * Enable campaign blueprints
     */
    use_campaign_blueprints?: boolean;
    /**
     * Enable automation conditions
     */
    use_automation_conditions?: boolean;
    /**
     * Enable automations
     */
    use_automations?: boolean;
    /**
     * Enable custom webhooks in automations
     */
    use_automation_customwebhooks?: boolean;
    /**
     * Enable HTML editor
     */
    use_html_editor?: boolean;
    /**
     * Enable contact export
     */
    use_contact_export?: boolean;
    /**
     * Enable custom merge tags
     */
    use_custom_merge_tags?: boolean;
    /**
     * Enable list redirection
     */
    use_list_redirection?: boolean;
    /**
     * Enable behavioral segmentation
     */
    use_behavioral_segmentation?: boolean;
    /**
     * Enable A/B split testing
     */
    use_ab_split?: boolean;
    /**
     * Enable smart email resource
     */
    use_smart_email_resource?: boolean;
    /**
     * Enable smart blueprints
     */
    use_smart_blueprint?: boolean;
    /**
     * Enable brand management
     */
    use_brand?: boolean;
    /**
     * Enable transactional email API
     */
    use_email_api?: boolean;
    /**
     * Insert reseller logo in emails
     */
    insert_reseller_logo?: boolean;
    /**
     * Enable tags in automations
     */
    use_tags_in_automation?: boolean;
    /**
     * Enable tags
     */
    use_tags?: boolean;
    /**
     * Enable forms
     */
    use_forms?: boolean;
    /**
     * Enable popups
     */
    use_popups?: boolean;
    /**
     * Enable pages
     */
    use_pages?: boolean;
    /**
     * Enable page redirection
     */
    use_pages_redirection?: boolean;
    /**
     * Enable AI content generation
     */
    use_ai_generation?: boolean;
};

