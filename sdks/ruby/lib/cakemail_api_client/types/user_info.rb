# frozen_string_literal: true

require_relative "operating_system_info"
require_relative "browser_info"
require_relative "device_info"
require "ostruct"
require "json"

module CakemailApiClient
  class UserInfo
    # @return [String] IP address of the user
    attr_reader :ip
    # @return [CakemailApiClient::OperatingSystemInfo] Operating system information
    attr_reader :os
    # @return [CakemailApiClient::BrowserInfo] Browser information
    attr_reader :browser
    # @return [CakemailApiClient::DeviceInfo] Device information
    attr_reader :device
    # @return [Boolean] Whether the user agent is a bot
    attr_reader :is_bot
    # @return [String] Raw user agent string
    attr_reader :raw
    # @return [OpenStruct] Additional properties unmapped to the current class definition
    attr_reader :additional_properties
    # @return [Object]
    attr_reader :_field_set
    protected :_field_set

    OMIT = Object.new

    # @param ip [String] IP address of the user
    # @param os [CakemailApiClient::OperatingSystemInfo] Operating system information
    # @param browser [CakemailApiClient::BrowserInfo] Browser information
    # @param device [CakemailApiClient::DeviceInfo] Device information
    # @param is_bot [Boolean] Whether the user agent is a bot
    # @param raw [String] Raw user agent string
    # @param additional_properties [OpenStruct] Additional properties unmapped to the current class definition
    # @return [CakemailApiClient::UserInfo]
    def initialize(os:, browser:, device:, ip: OMIT, is_bot: OMIT, raw: OMIT, additional_properties: nil)
      @ip = ip if ip != OMIT
      @os = os
      @browser = browser
      @device = device
      @is_bot = is_bot if is_bot != OMIT
      @raw = raw if raw != OMIT
      @additional_properties = additional_properties
      @_field_set = {
        "ip": ip,
        "os": os,
        "browser": browser,
        "device": device,
        "is_bot": is_bot,
        "raw": raw
      }.reject do |_k, v|
        v == OMIT
      end
    end

    # Deserialize a JSON object to an instance of UserInfo
    #
    # @param json_object [String]
    # @return [CakemailApiClient::UserInfo]
    def self.from_json(json_object:)
      struct = JSON.parse(json_object, object_class: OpenStruct)
      parsed_json = JSON.parse(json_object)
      ip = struct["ip"]
      if parsed_json["os"].nil?
        os = nil
      else
        os = parsed_json["os"].to_json
        os = CakemailApiClient::OperatingSystemInfo.from_json(json_object: os)
      end
      if parsed_json["browser"].nil?
        browser = nil
      else
        browser = parsed_json["browser"].to_json
        browser = CakemailApiClient::BrowserInfo.from_json(json_object: browser)
      end
      if parsed_json["device"].nil?
        device = nil
      else
        device = parsed_json["device"].to_json
        device = CakemailApiClient::DeviceInfo.from_json(json_object: device)
      end
      is_bot = struct["is_bot"]
      raw = struct["raw"]
      new(
        ip: ip,
        os: os,
        browser: browser,
        device: device,
        is_bot: is_bot,
        raw: raw,
        additional_properties: struct
      )
    end

    # Serialize an instance of UserInfo to a JSON object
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
      obj.ip&.is_a?(String) != false || raise("Passed value for field obj.ip is not the expected type, validation failed.")
      CakemailApiClient::OperatingSystemInfo.validate_raw(obj: obj.os)
      CakemailApiClient::BrowserInfo.validate_raw(obj: obj.browser)
      CakemailApiClient::DeviceInfo.validate_raw(obj: obj.device)
      obj.is_bot&.is_a?(Boolean) != false || raise("Passed value for field obj.is_bot is not the expected type, validation failed.")
      obj.raw&.is_a?(String) != false || raise("Passed value for field obj.raw is not the expected type, validation failed.")
    end
  end
end
