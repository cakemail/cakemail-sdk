# frozen_string_literal: true

require_relative "languages"
require_relative "template"
require_relative "sender"
require "ostruct"
require "json"

module CakemailApiClient
  class SystemEmailTemplate
    # @return [CakemailApiClient::Languages]
    attr_reader :language
    # @return [CakemailApiClient::Template]
    attr_reader :template
    # @return [CakemailApiClient::Sender]
    attr_reader :sender
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param language [CakemailApiClient::Languages]
    # @param template [CakemailApiClient::Template]
    # @param sender [CakemailApiClient::Sender]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::SystemEmailTemplate]
    def initialize(language:, template: OMIT, sender: OMIT, additional_properties: nil)
      @language = language
      @template = template if template != OMIT
      @sender = sender if sender != OMIT
      @additional_properties = additional_properties
      @_field_set = { "language": language, "template": template, "sender": sender }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of SystemEmailTemplate
    #
    # @param json_object [String]
    # @return [CakemailApiClient::SystemEmailTemplate]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      language = struct["language"]
      if parsed_json["template"].nil?
        template = nil
      else
        template = parsed_json["template"].to_json
        template = CakemailApiClient::Template.from_json(json_object: template)
      end
      if parsed_json["sender"].nil?
        sender = nil
      else
        sender = parsed_json["sender"].to_json
        sender = CakemailApiClient::Sender.from_json(json_object: sender)
      end
      new(
        language: language,
        template: template,
        sender: sender,
        additional_properties: struct
      )
    end

    # Serialize an instance of SystemEmailTemplate to a JSON object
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
      obj.language.is_a?(CakemailApiClient::Languages) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.template.nil? || CakemailApiClient::Template.validate_raw(obj: obj.template)
      obj.sender.nil? || CakemailApiClient::Sender.validate_raw(obj: obj.sender)
    end
  end
end
