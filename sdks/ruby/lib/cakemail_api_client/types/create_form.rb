# frozen_string_literal: true

require_relative "form_status"
require_relative "form_content"
require_relative "form_redirections"
require_relative "languages"
require "ostruct"
require "json"

module CakemailApiClient
  class CreateForm
    # @return [String] Name of the form
    attr_reader :name
    # @return [CakemailApiClient::FormStatus] Publication status of the form
    attr_reader :status
    # @return [CakemailApiClient::FormContent] HTML content of the form
    attr_reader :content
    # @return [CakemailApiClient::FormRedirections] Post-action redirect URLs
    attr_reader :redirections
    # @return [Integer] ID of the contact list to subscribe to
    attr_reader :list_id
    # @return [CakemailApiClient::Languages] Language of the form
    attr_reader :language
    # @return [Boolean] Whether to use double opt-in
    attr_reader :double_opt_in
    # @return [String]
    attr_reader :type
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param name [String] Name of the form
    # @param status [CakemailApiClient::FormStatus] Publication status of the form
    # @param content [CakemailApiClient::FormContent] HTML content of the form
    # @param redirections [CakemailApiClient::FormRedirections] Post-action redirect URLs
    # @param list_id [Integer] ID of the contact list to subscribe to
    # @param language [CakemailApiClient::Languages] Language of the form
    # @param double_opt_in [Boolean] Whether to use double opt-in
    # @param type [String]
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::CreateForm]
    def initialize(name:, content:, list_id:, language:, status: OMIT, redirections: OMIT, double_opt_in: OMIT,
                   type: OMIT, additional_properties: nil)
      @name = name
      @status = status if status != OMIT
      @content = content
      @redirections = redirections if redirections != OMIT
      @list_id = list_id
      @language = language
      @double_opt_in = double_opt_in if double_opt_in != OMIT
      @type = type if type != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "name": name,
        "status": status,
        "content": content,
        "redirections": redirections,
        "list_id": list_id,
        "language": language,
        "double_opt_in": double_opt_in,
        "type": type
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of CreateForm
    #
    # @param json_object [String]
    # @return [CakemailApiClient::CreateForm]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      name = struct["name"]
      status = struct["status"]
      if parsed_json["content"].nil?
        content = nil
      else
        content = parsed_json["content"].to_json
        content = CakemailApiClient::FormContent.from_json(json_object: content)
      end
      if parsed_json["redirections"].nil?
        redirections = nil
      else
        redirections = parsed_json["redirections"].to_json
        redirections = CakemailApiClient::FormRedirections.from_json(json_object: redirections)
      end
      list_id = struct["list_id"]
      language = struct["language"]
      double_opt_in = struct["double_opt_in"]
      type = struct["type"]
      new(
        name: name,
        status: status,
        content: content,
        redirections: redirections,
        list_id: list_id,
        language: language,
        double_opt_in: double_opt_in,
        type: type,
        additional_properties: struct
      )
    end

    # Serialize an instance of CreateForm to a JSON object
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
      obj.name.is_a?(String) != false || raise("Passed value for field obj.name is not the expected type, validation failed.")
      obj.status&.is_a?(CakemailApiClient::FormStatus) != false || raise("Passed value for field obj.status is not the expected type, validation failed.")
      CakemailApiClient::FormContent.validate_raw(obj: obj.content)
      obj.redirections.nil? || CakemailApiClient::FormRedirections.validate_raw(obj: obj.redirections)
      obj.list_id.is_a?(Integer) != false || raise("Passed value for field obj.list_id is not the expected type, validation failed.")
      obj.language.is_a?(CakemailApiClient::Languages) != false || raise("Passed value for field obj.language is not the expected type, validation failed.")
      obj.double_opt_in&.is_a?(Boolean) != false || raise("Passed value for field obj.double_opt_in is not the expected type, validation failed.")
      obj.type&.is_a?(String) != false || raise("Passed value for field obj.type is not the expected type, validation failed.")
    end
  end
end
