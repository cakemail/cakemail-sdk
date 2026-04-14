# frozen_string_literal: true

require "ostruct"
require "json"

module CakemailApiClient
  class UpdateTransactionalEmailFromTemplate
    # @return [String]
    attr_reader :subject
    # @return [Integer]
    attr_reader :template_id
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param subject [String]
    # @param template_id [Integer]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UpdateTransactionalEmailFromTemplate]
    def initialize(template_id:, subject: OMIT, additional_properties: nil)
      @subject = subject if subject != OMIT
      @template_id = template_id
      @additional_properties = additional_properties
      @_field_set = { "subject": subject, "template_id": template_id }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UpdateTransactionalEmailFromTemplate
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UpdateTransactionalEmailFromTemplate]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      subject = struct["subject"]
      template_id = struct["template_id"]
      new(
        subject: subject,
        template_id: template_id,
        additional_properties: struct
      )
    end

    # Serialize an instance of UpdateTransactionalEmailFromTemplate to a JSON object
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
      obj.subject&.is_a?(String) != false || raise("Passed value for field obj.subject is not the expected type, validation failed.")
      obj.template_id.is_a?(Integer) != false || raise("Passed value for field obj.template_id is not the expected type, validation failed.")
    end
  end
end
