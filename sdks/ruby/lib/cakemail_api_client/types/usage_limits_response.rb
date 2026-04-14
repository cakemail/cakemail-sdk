# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class UsageLimitsResponse
    # @return [Integer] Start date of the current billing period (Unix epoch)
    attr_reader :starts_on
    # @return [Integer] Maximum number of emails per campaign
    attr_reader :per_campaign
    # @return [Integer] Maximum number of emails per month
    attr_reader :per_month
    # @return [Integer] Remaining email sends for the current period
    attr_reader :remaining
    # @return [Integer] Maximum number of contacts across all lists
    attr_reader :maximum_contacts
    # @return [Integer] Maximum number of lists (-1 = unlimited)
    attr_reader :lists
    # @return [Integer] Maximum number of users (-1 = unlimited)
    attr_reader :users
    # @return [Integer] Maximum number of campaign blueprints (-1 = unlimited)
    attr_reader :campaign_blueprints
    # @return [Integer] Maximum number of automation conditions (-1 = unlimited)
    attr_reader :automation_conditions
    # @return [Boolean] A/B split testing feature enabled
    attr_reader :use_ab_split
    # @return [Boolean] Automation conditions feature enabled
    attr_reader :use_automation_conditions
    # @return [Boolean] Automations feature enabled
    attr_reader :use_automations
    # @return [Boolean] Custom webhooks in automations enabled
    attr_reader :use_automation_customwebhooks
    # @return [Boolean] Behavioral segmentation feature enabled
    attr_reader :use_behavioral_segmentation
    # @return [Boolean] Brand management feature enabled
    attr_reader :use_brand
    # @return [Boolean] Campaign blueprints feature enabled
    attr_reader :use_campaign_blueprints
    # @return [Boolean] Contact export feature enabled
    attr_reader :use_contact_export
    # @return [Boolean] Custom merge tags feature enabled
    attr_reader :use_custom_merge_tags
    # @return [Boolean] Transactional Email API feature enabled
    attr_reader :use_email_api
    # @return [Boolean] HTML editor feature enabled
    attr_reader :use_html_editor
    # @return [Boolean] List redirection feature enabled
    attr_reader :use_list_redirection
    # @return [Boolean] Smart email resource feature enabled
    attr_reader :use_smart_email_resource
    # @return [Boolean] Smart blueprint feature enabled
    attr_reader :use_smart_blueprint
    # @return [Boolean] Tags in automation feature enabled
    attr_reader :use_tags_in_automation
    # @return [Boolean] Tags feature enabled
    attr_reader :use_tags
    # @return [Boolean] Reseller logo insertion enabled
    attr_reader :insert_reseller_logo
    # @return [Boolean] Forms feature enabled
    attr_reader :use_forms
    # @return [Boolean] Popups feature enabled
    attr_reader :use_popups
    # @return [Boolean] Pages feature enabled
    attr_reader :use_pages
    # @return [Boolean] Pages redirection feature enabled
    attr_reader :use_pages_redirection
    # @return [Boolean] AI content generation feature enabled
    attr_reader :use_ai_generation
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param starts_on [Integer] Start date of the current billing period (Unix epoch)
    # @param per_campaign [Integer] Maximum number of emails per campaign
    # @param per_month [Integer] Maximum number of emails per month
    # @param remaining [Integer] Remaining email sends for the current period
    # @param maximum_contacts [Integer] Maximum number of contacts across all lists
    # @param lists [Integer] Maximum number of lists (-1 = unlimited)
    # @param users [Integer] Maximum number of users (-1 = unlimited)
    # @param campaign_blueprints [Integer] Maximum number of campaign blueprints (-1 = unlimited)
    # @param automation_conditions [Integer] Maximum number of automation conditions (-1 = unlimited)
    # @param use_ab_split [Boolean] A/B split testing feature enabled
    # @param use_automation_conditions [Boolean] Automation conditions feature enabled
    # @param use_automations [Boolean] Automations feature enabled
    # @param use_automation_customwebhooks [Boolean] Custom webhooks in automations enabled
    # @param use_behavioral_segmentation [Boolean] Behavioral segmentation feature enabled
    # @param use_brand [Boolean] Brand management feature enabled
    # @param use_campaign_blueprints [Boolean] Campaign blueprints feature enabled
    # @param use_contact_export [Boolean] Contact export feature enabled
    # @param use_custom_merge_tags [Boolean] Custom merge tags feature enabled
    # @param use_email_api [Boolean] Transactional Email API feature enabled
    # @param use_html_editor [Boolean] HTML editor feature enabled
    # @param use_list_redirection [Boolean] List redirection feature enabled
    # @param use_smart_email_resource [Boolean] Smart email resource feature enabled
    # @param use_smart_blueprint [Boolean] Smart blueprint feature enabled
    # @param use_tags_in_automation [Boolean] Tags in automation feature enabled
    # @param use_tags [Boolean] Tags feature enabled
    # @param insert_reseller_logo [Boolean] Reseller logo insertion enabled
    # @param use_forms [Boolean] Forms feature enabled
    # @param use_popups [Boolean] Popups feature enabled
    # @param use_pages [Boolean] Pages feature enabled
    # @param use_pages_redirection [Boolean] Pages redirection feature enabled
    # @param use_ai_generation [Boolean] AI content generation feature enabled
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UsageLimitsResponse]
    def initialize(starts_on: OMIT, per_campaign: OMIT, per_month: OMIT, remaining: OMIT, maximum_contacts: OMIT,
                   lists: OMIT, users: OMIT, campaign_blueprints: OMIT, automation_conditions: OMIT, use_ab_split: OMIT, use_automation_conditions: OMIT, use_automations: OMIT, use_automation_customwebhooks: OMIT, use_behavioral_segmentation: OMIT, use_brand: OMIT, use_campaign_blueprints: OMIT, use_contact_export: OMIT, use_custom_merge_tags: OMIT, use_email_api: OMIT, use_html_editor: OMIT, use_list_redirection: OMIT, use_smart_email_resource: OMIT, use_smart_blueprint: OMIT, use_tags_in_automation: OMIT, use_tags: OMIT, insert_reseller_logo: OMIT, use_forms: OMIT, use_popups: OMIT, use_pages: OMIT, use_pages_redirection: OMIT, use_ai_generation: OMIT, additional_properties: nil)
      @starts_on = starts_on if starts_on != OMIT
      @per_campaign = per_campaign if per_campaign != OMIT
      @per_month = per_month if per_month != OMIT
      @remaining = remaining if remaining != OMIT
      @maximum_contacts = maximum_contacts if maximum_contacts != OMIT
      @lists = lists if lists != OMIT
      @users = users if users != OMIT
      @campaign_blueprints = campaign_blueprints if campaign_blueprints != OMIT
      @automation_conditions = automation_conditions if automation_conditions != OMIT
      @use_ab_split = use_ab_split if use_ab_split != OMIT
      @use_automation_conditions = use_automation_conditions if use_automation_conditions != OMIT
      @use_automations = use_automations if use_automations != OMIT
      @use_automation_customwebhooks = use_automation_customwebhooks if use_automation_customwebhooks != OMIT
      @use_behavioral_segmentation = use_behavioral_segmentation if use_behavioral_segmentation != OMIT
      @use_brand = use_brand if use_brand != OMIT
      @use_campaign_blueprints = use_campaign_blueprints if use_campaign_blueprints != OMIT
      @use_contact_export = use_contact_export if use_contact_export != OMIT
      @use_custom_merge_tags = use_custom_merge_tags if use_custom_merge_tags != OMIT
      @use_email_api = use_email_api if use_email_api != OMIT
      @use_html_editor = use_html_editor if use_html_editor != OMIT
      @use_list_redirection = use_list_redirection if use_list_redirection != OMIT
      @use_smart_email_resource = use_smart_email_resource if use_smart_email_resource != OMIT
      @use_smart_blueprint = use_smart_blueprint if use_smart_blueprint != OMIT
      @use_tags_in_automation = use_tags_in_automation if use_tags_in_automation != OMIT
      @use_tags = use_tags if use_tags != OMIT
      @insert_reseller_logo = insert_reseller_logo if insert_reseller_logo != OMIT
      @use_forms = use_forms if use_forms != OMIT
      @use_popups = use_popups if use_popups != OMIT
      @use_pages = use_pages if use_pages != OMIT
      @use_pages_redirection = use_pages_redirection if use_pages_redirection != OMIT
      @use_ai_generation = use_ai_generation if use_ai_generation != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "starts_on": starts_on,
        "per_campaign": per_campaign,
        "per_month": per_month,
        "remaining": remaining,
        "maximum_contacts": maximum_contacts,
        "lists": lists,
        "users": users,
        "campaign_blueprints": campaign_blueprints,
        "automation_conditions": automation_conditions,
        "use_ab_split": use_ab_split,
        "use_automation_conditions": use_automation_conditions,
        "use_automations": use_automations,
        "use_automation_customwebhooks": use_automation_customwebhooks,
        "use_behavioral_segmentation": use_behavioral_segmentation,
        "use_brand": use_brand,
        "use_campaign_blueprints": use_campaign_blueprints,
        "use_contact_export": use_contact_export,
        "use_custom_merge_tags": use_custom_merge_tags,
        "use_email_api": use_email_api,
        "use_html_editor": use_html_editor,
        "use_list_redirection": use_list_redirection,
        "use_smart_email_resource": use_smart_email_resource,
        "use_smart_blueprint": use_smart_blueprint,
        "use_tags_in_automation": use_tags_in_automation,
        "use_tags": use_tags,
        "insert_reseller_logo": insert_reseller_logo,
        "use_forms": use_forms,
        "use_popups": use_popups,
        "use_pages": use_pages,
        "use_pages_redirection": use_pages_redirection,
        "use_ai_generation": use_ai_generation
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UsageLimitsResponse
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UsageLimitsResponse]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      starts_on = struct["starts_on"]
      per_campaign = struct["per_campaign"]
      per_month = struct["per_month"]
      remaining = struct["remaining"]
      maximum_contacts = struct["maximum_contacts"]
      lists = struct["lists"]
      users = struct["users"]
      campaign_blueprints = struct["campaign_blueprints"]
      automation_conditions = struct["automation_conditions"]
      use_ab_split = struct["use_ab_split"]
      use_automation_conditions = struct["use_automation_conditions"]
      use_automations = struct["use_automations"]
      use_automation_customwebhooks = struct["use_automation_customwebhooks"]
      use_behavioral_segmentation = struct["use_behavioral_segmentation"]
      use_brand = struct["use_brand"]
      use_campaign_blueprints = struct["use_campaign_blueprints"]
      use_contact_export = struct["use_contact_export"]
      use_custom_merge_tags = struct["use_custom_merge_tags"]
      use_email_api = struct["use_email_api"]
      use_html_editor = struct["use_html_editor"]
      use_list_redirection = struct["use_list_redirection"]
      use_smart_email_resource = struct["use_smart_email_resource"]
      use_smart_blueprint = struct["use_smart_blueprint"]
      use_tags_in_automation = struct["use_tags_in_automation"]
      use_tags = struct["use_tags"]
      insert_reseller_logo = struct["insert_reseller_logo"]
      use_forms = struct["use_forms"]
      use_popups = struct["use_popups"]
      use_pages = struct["use_pages"]
      use_pages_redirection = struct["use_pages_redirection"]
      use_ai_generation = struct["use_ai_generation"]
      new(
        starts_on: starts_on,
        per_campaign: per_campaign,
        per_month: per_month,
        remaining: remaining,
        maximum_contacts: maximum_contacts,
        lists: lists,
        users: users,
        campaign_blueprints: campaign_blueprints,
        automation_conditions: automation_conditions,
        use_ab_split: use_ab_split,
        use_automation_conditions: use_automation_conditions,
        use_automations: use_automations,
        use_automation_customwebhooks: use_automation_customwebhooks,
        use_behavioral_segmentation: use_behavioral_segmentation,
        use_brand: use_brand,
        use_campaign_blueprints: use_campaign_blueprints,
        use_contact_export: use_contact_export,
        use_custom_merge_tags: use_custom_merge_tags,
        use_email_api: use_email_api,
        use_html_editor: use_html_editor,
        use_list_redirection: use_list_redirection,
        use_smart_email_resource: use_smart_email_resource,
        use_smart_blueprint: use_smart_blueprint,
        use_tags_in_automation: use_tags_in_automation,
        use_tags: use_tags,
        insert_reseller_logo: insert_reseller_logo,
        use_forms: use_forms,
        use_popups: use_popups,
        use_pages: use_pages,
        use_pages_redirection: use_pages_redirection,
        use_ai_generation: use_ai_generation,
        additional_properties: struct
      )
    end

    # Serialize an instance of UsageLimitsResponse to a JSON object
    #
    # @return [String]
    def to_json(*_args)
      @_field_set&.to_json
    end

    # Leveraged for Union-type generation, validate_raw attempts to parse the given
    #  hash and check each fields type against the current object's property
    #  definitions.
    #
    # @param obj [Object]
    # @return [Void]
    def self.validate_raw(obj:)
      obj.starts_on&.is_a?(Integer) != false || raise("Passed value for field obj.starts_on is not the expected type, validation failed.")
      obj.per_campaign&.is_a?(Integer) != false || raise("Passed value for field obj.per_campaign is not the expected type, validation failed.")
      obj.per_month&.is_a?(Integer) != false || raise("Passed value for field obj.per_month is not the expected type, validation failed.")
      obj.remaining&.is_a?(Integer) != false || raise("Passed value for field obj.remaining is not the expected type, validation failed.")
      obj.maximum_contacts&.is_a?(Integer) != false || raise("Passed value for field obj.maximum_contacts is not the expected type, validation failed.")
      obj.lists&.is_a?(Integer) != false || raise("Passed value for field obj.lists is not the expected type, validation failed.")
      obj.users&.is_a?(Integer) != false || raise("Passed value for field obj.users is not the expected type, validation failed.")
      obj.campaign_blueprints&.is_a?(Integer) != false || raise("Passed value for field obj.campaign_blueprints is not the expected type, validation failed.")
      obj.automation_conditions&.is_a?(Integer) != false || raise("Passed value for field obj.automation_conditions is not the expected type, validation failed.")
      obj.use_ab_split&.is_a?(Boolean) != false || raise("Passed value for field obj.use_ab_split is not the expected type, validation failed.")
      obj.use_automation_conditions&.is_a?(Boolean) != false || raise("Passed value for field obj.use_automation_conditions is not the expected type, validation failed.")
      obj.use_automations&.is_a?(Boolean) != false || raise("Passed value for field obj.use_automations is not the expected type, validation failed.")
      obj.use_automation_customwebhooks&.is_a?(Boolean) != false || raise("Passed value for field obj.use_automation_customwebhooks is not the expected type, validation failed.")
      obj.use_behavioral_segmentation&.is_a?(Boolean) != false || raise("Passed value for field obj.use_behavioral_segmentation is not the expected type, validation failed.")
      obj.use_brand&.is_a?(Boolean) != false || raise("Passed value for field obj.use_brand is not the expected type, validation failed.")
      obj.use_campaign_blueprints&.is_a?(Boolean) != false || raise("Passed value for field obj.use_campaign_blueprints is not the expected type, validation failed.")
      obj.use_contact_export&.is_a?(Boolean) != false || raise("Passed value for field obj.use_contact_export is not the expected type, validation failed.")
      obj.use_custom_merge_tags&.is_a?(Boolean) != false || raise("Passed value for field obj.use_custom_merge_tags is not the expected type, validation failed.")
      obj.use_email_api&.is_a?(Boolean) != false || raise("Passed value for field obj.use_email_api is not the expected type, validation failed.")
      obj.use_html_editor&.is_a?(Boolean) != false || raise("Passed value for field obj.use_html_editor is not the expected type, validation failed.")
      obj.use_list_redirection&.is_a?(Boolean) != false || raise("Passed value for field obj.use_list_redirection is not the expected type, validation failed.")
      obj.use_smart_email_resource&.is_a?(Boolean) != false || raise("Passed value for field obj.use_smart_email_resource is not the expected type, validation failed.")
      obj.use_smart_blueprint&.is_a?(Boolean) != false || raise("Passed value for field obj.use_smart_blueprint is not the expected type, validation failed.")
      obj.use_tags_in_automation&.is_a?(Boolean) != false || raise("Passed value for field obj.use_tags_in_automation is not the expected type, validation failed.")
      obj.use_tags&.is_a?(Boolean) != false || raise("Passed value for field obj.use_tags is not the expected type, validation failed.")
      obj.insert_reseller_logo&.is_a?(Boolean) != false || raise("Passed value for field obj.insert_reseller_logo is not the expected type, validation failed.")
      obj.use_forms&.is_a?(Boolean) != false || raise("Passed value for field obj.use_forms is not the expected type, validation failed.")
      obj.use_popups&.is_a?(Boolean) != false || raise("Passed value for field obj.use_popups is not the expected type, validation failed.")
      obj.use_pages&.is_a?(Boolean) != false || raise("Passed value for field obj.use_pages is not the expected type, validation failed.")
      obj.use_pages_redirection&.is_a?(Boolean) != false || raise("Passed value for field obj.use_pages_redirection is not the expected type, validation failed.")
      obj.use_ai_generation&.is_a?(Boolean) != false || raise("Passed value for field obj.use_ai_generation is not the expected type, validation failed.")
    end
  end
end
