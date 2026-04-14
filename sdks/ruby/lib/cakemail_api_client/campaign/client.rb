# frozen_string_literal: true

require_relative "../../requests"
require_relative "../types/campaigns_response"
require_relative "../types/audience"
require_relative "../types/tracking"
require_relative "../types/sender_and_name"
require_relative "../types/campaign_content"
require_relative "../types/create_campaign_response"
require_relative "../types/campaign_response"
require_relative "../types/delete_campaign_response"
require_relative "../types/patch_tracking"
require_relative "../types/patch_campaign_content"
require_relative "../types/patch_campaign_response"
require_relative "../types/render_campaign_response"
require_relative "../types/test_email_type"
require_relative "../types/send_test_email_response"
require_relative "../types/schedule_campaign"
require_relative "../types/schedule_campaign_response"
require_relative "../types/suspend_campaign_response"
require_relative "../types/resume_campaign_response"
require_relative "../types/cancel_campaign_response"
require_relative "../types/archive_campaign_response"
require_relative "../types/campaign_revisions_response"
require_relative "../types/links_response"
require "async"

module CakemailApiClient
  class CampaignClient
    # @return [CakemailApiClient::RequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::RequestClient]
    # @return [CakemailApiClient::CampaignClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all campaigns in the account. Results can be filtered by name,
    #  status, and type, and sorted by name, creation date, or scheduled date.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `name`
    #  - `type`
    #  - `list_id`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    #  - `scheduled_for`
    #  - `scheduled_on`
    #  - `updated_on`
    #  - `type`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaigns
    def list_campaigns(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil,
                       request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count,
          "filter": filter,
          "sort": sort
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns"
      end
      CakemailApiClient::CampaignsResponse.from_json(json_object: response.body)
    end

    # Create a new campaign in draft status. Requires a name, audience (list
    #  and optional segment), and content. The campaign must be scheduled
    #  separately after creation.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the campaign
    # @param audience [Hash] Target audience for the campaignRequest of type CakemailApiClient::Audience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param tracking [Hash] Tracking settings for the campaignRequest of type CakemailApiClient::Tracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    #   * :additional_params (String)
    # @param sender [Hash] Sender email and name for the campaignRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param reply_to_email [String] Specify a different reply-to email address than the sender
    # @param content [Hash] Email content of the campaignRequest of type CakemailApiClient::CampaignContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    #   * :type (CakemailApiClient::ContentType)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :template (Hash)
    #     * :id (Integer)
    #     * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :blueprint (Hash)
    #     * :id (Integer)
    #   * :default_unsubscribe_link (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_campaign(name: "name")
    def create_campaign(name:, account_id: nil, audience: nil, tracking: nil, sender: nil, reply_to_email: nil,
                        content: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          audience: audience,
          tracking: tracking,
          sender: sender,
          reply_to_email: reply_to_email,
          content: content
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns"
      end
      CakemailApiClient::CreateCampaignResponse.from_json(json_object: response.body)
    end

    # Retrieve the full details of a campaign, including its content,
    #  audience, tracking settings, sender, scheduling, and status.
    #
    # @param campaign_id [Integer]
    # @param revision_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign(campaign_id: 1)
    def get_campaign(campaign_id:, revision_id: nil, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "revision_id": revision_id,
          "account_id": account_id
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}"
      end
      CakemailApiClient::CampaignResponse.from_json(json_object: response.body)
    end

    # Delete a campaign. Only campaigns in draft status can be deleted. To
    #  remove a delivered or scheduled campaign, archive it instead.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_campaign(campaign_id: 1)
    def delete_campaign(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.delete do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}"
      end
      CakemailApiClient::DeleteCampaignResponse.from_json(json_object: response.body)
    end

    # Update a campaign's name, content, or tracking settings. All fields are
    #  optional — only provided fields are updated. The campaign must be in
    #  draft status to update its content.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the campaign
    # @param audience [Hash] Target audience for the campaignRequest of type CakemailApiClient::Audience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param tracking [Hash] Tracking settings for the campaignRequest of type CakemailApiClient::PatchTracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    #   * :additional_params (String)
    # @param sender [Hash] Sender email and name for the campaignRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param reply_to_email [String] Specify a different reply-to email address than the sender
    # @param content [Hash] Email content of the campaignRequest of type CakemailApiClient::PatchCampaignContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    #   * :type (CakemailApiClient::ContentType)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :default_unsubscribe_link (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_campaign(campaign_id: 1)
    def patch_campaign(campaign_id:, account_id: nil, name: nil, audience: nil, tracking: nil, sender: nil,
                       reply_to_email: nil, content: nil, request_options: nil)
      response = @request_client.conn.patch do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = {
          **(request_options&.additional_body_parameters || {}),
          name: name,
          audience: audience,
          tracking: tracking,
          sender: sender,
          reply_to_email: reply_to_email,
          content: content
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}"
      end
      CakemailApiClient::PatchCampaignResponse.from_json(json_object: response.body)
    end

    # Render a campaign's HTML and text content with merge tags replaced.
    #  Returns the final content as it would appear to a recipient.
    #
    # @param campaign_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RenderCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_campaign(campaign_id: 1)
    def render_campaign(campaign_id:, contact_id: nil, account_id: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "contact_id": contact_id,
          "account_id": account_id
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/render"
      end
      CakemailApiClient::RenderCampaignResponse.from_json(json_object: response.body)
    end

    # Send a test email for a campaign to one or more email addresses.
    #  The test email renders the campaign content exactly as recipients
    #  would see it, including merge tags and tracking links.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String]
    # @param type [CakemailApiClient::TestEmailType]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTestEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_test_email(campaign_id: 1, email: "email")
    def send_test_email(campaign_id:, email:, account_id: nil, type: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request_options&.additional_body_parameters || {}), email: email, type: type }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/send-test"
      end
      CakemailApiClient::SendTestEmailResponse.from_json(json_object: response.body)
    end

    # Schedule a campaign for delivery. Optionally specify a date and time
    #  to send. If no date is provided, the campaign is sent immediately.
    #  The account must have a verified mailing address before scheduling.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::ScheduleCampaign, as a Hash
    #   * :date (Integer)
    #   * :html_empty (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ScheduleCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.schedule_campaign(campaign_id: 1, request: {  })
    def schedule_campaign(campaign_id:, request:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/schedule"
      end
      CakemailApiClient::ScheduleCampaignResponse.from_json(json_object: response.body)
    end

    # Remove a campaign from the delivery schedule, returning it to draft
    #  status. Only works for campaigns that have not yet started delivering.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ScheduleCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unschedule_campaign(campaign_id: 1)
    def unschedule_campaign(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/unschedule"
      end
      CakemailApiClient::ScheduleCampaignResponse.from_json(json_object: response.body)
    end

    # Change the scheduled delivery date of an already-scheduled campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::ScheduleCampaign, as a Hash
    #   * :date (Integer)
    #   * :html_empty (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ScheduleCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reschedule_campaign(campaign_id: 1, request: {  })
    def reschedule_campaign(campaign_id:, request:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/reschedule"
      end
      CakemailApiClient::ScheduleCampaignResponse.from_json(json_object: response.body)
    end

    # Pause a campaign that is currently delivering. Delivery stops and can
    #  be resumed later with the resume endpoint.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suspend_campaign(campaign_id: 1)
    def suspend_campaign(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/suspend"
      end
      CakemailApiClient::SuspendCampaignResponse.from_json(json_object: response.body)
    end

    # Resume delivery of a previously suspended campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResumeCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resume_campaign(campaign_id: 1)
    def resume_campaign(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/resume"
      end
      CakemailApiClient::ResumeCampaignResponse.from_json(json_object: response.body)
    end

    # Cancel a campaign that is scheduled or currently delivering. Unlike
    #  suspend, a canceled campaign cannot be resumed.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CancelCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.cancel_campaign(campaign_id: 1)
    def cancel_campaign(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/cancel"
      end
      CakemailApiClient::CancelCampaignResponse.from_json(json_object: response.body)
    end

    # You can only delete a campaign when the status is draft. However, if you want to
    #  remove a campaign from your list of active campaigns, you can archive it.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.archive_campaign(campaign_id: 1)
    def archive_campaign(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/archive"
      end
      CakemailApiClient::ArchiveCampaignResponse.from_json(json_object: response.body)
    end

    # Restore a previously archived campaign back to the active campaign list.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unarchive_campaign(campaign_id: 1)
    def unarchive_campaign(campaign_id:, account_id: nil, request_options: nil)
      response = @request_client.conn.post do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/unarchive"
      end
      CakemailApiClient::ArchiveCampaignResponse.from_json(json_object: response.body)
    end

    # List all saved revisions of a campaign's content. Each revision
    #  captures a snapshot of the campaign at a point in time.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignRevisionsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_revisions(campaign_id: 1)
    def get_campaign_revisions(campaign_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
                               request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/revisions"
      end
      CakemailApiClient::CampaignRevisionsResponse.from_json(json_object: response.body)
    end

    # List all tracked links in a campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::LinksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_links(campaign_id: 1)
    def list_links(campaign_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
      response = @request_client.conn.get do |req|
        req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
        req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
        req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
        req.params = {
          **(request_options&.additional_query_parameters || {}),
          "account_id": account_id,
          "page": page,
          "per_page": per_page,
          "with_count": with_count
        }.compact
        req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/links"
      end
      CakemailApiClient::LinksResponse.from_json(json_object: response.body)
    end
  end

  class AsyncCampaignClient
    # @return [CakemailApiClient::AsyncRequestClient]
    attr_reader :request_client

    # @param request_client [CakemailApiClient::AsyncRequestClient]
    # @return [CakemailApiClient::AsyncCampaignClient]
    def initialize(request_client:)
      @request_client = request_client
    end

    # List all campaigns in the account. Results can be filtered by name,
    #  status, and type, and sorted by name, creation date, or scheduled date.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param filter [String] Valid Terms:
    #  - `status`
    #  - `name`
    #  - `type`
    #  - `list_id`
    #  Valid Operators:
    #  - `==`
    #  Query separator:
    #  - `;`
    # @param sort [String] Sort term and direction, using syntax `[-|+]term`.
    #  Valid terms:
    #  - `name`
    #  - `created_on`
    #  - `scheduled_for`
    #  - `scheduled_on`
    #  - `updated_on`
    #  - `type`
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_campaigns
    def list_campaigns(account_id: nil, page: nil, per_page: nil, with_count: nil, filter: nil, sort: nil,
                       request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count,
            "filter": filter,
            "sort": sort
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns"
        end
        CakemailApiClient::CampaignsResponse.from_json(json_object: response.body)
      end
    end

    # Create a new campaign in draft status. Requires a name, audience (list
    #  and optional segment), and content. The campaign must be scheduled
    #  separately after creation.
    #
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the campaign
    # @param audience [Hash] Target audience for the campaignRequest of type CakemailApiClient::Audience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param tracking [Hash] Tracking settings for the campaignRequest of type CakemailApiClient::Tracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    #   * :additional_params (String)
    # @param sender [Hash] Sender email and name for the campaignRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param reply_to_email [String] Specify a different reply-to email address than the sender
    # @param content [Hash] Email content of the campaignRequest of type CakemailApiClient::CampaignContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    #   * :type (CakemailApiClient::ContentType)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :template (Hash)
    #     * :id (Integer)
    #     * :custom_attributes (Array<CakemailApiClient::TemplateCustomAttributes>)
    #   * :blueprint (Hash)
    #     * :id (Integer)
    #   * :default_unsubscribe_link (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CreateCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.create_campaign(name: "name")
    def create_campaign(name:, account_id: nil, audience: nil, tracking: nil, sender: nil, reply_to_email: nil,
                        content: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            audience: audience,
            tracking: tracking,
            sender: sender,
            reply_to_email: reply_to_email,
            content: content
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns"
        end
        CakemailApiClient::CreateCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Retrieve the full details of a campaign, including its content,
    #  audience, tracking settings, sender, scheduling, and status.
    #
    # @param campaign_id [Integer]
    # @param revision_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign(campaign_id: 1)
    def get_campaign(campaign_id:, revision_id: nil, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "revision_id": revision_id,
            "account_id": account_id
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}"
        end
        CakemailApiClient::CampaignResponse.from_json(json_object: response.body)
      end
    end

    # Delete a campaign. Only campaigns in draft status can be deleted. To
    #  remove a delivered or scheduled campaign, archive it instead.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::DeleteCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.delete_campaign(campaign_id: 1)
    def delete_campaign(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.delete do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}"
        end
        CakemailApiClient::DeleteCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Update a campaign's name, content, or tracking settings. All fields are
    #  optional — only provided fields are updated. The campaign must be in
    #  draft status to update its content.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param name [String] Name of the campaign
    # @param audience [Hash] Target audience for the campaignRequest of type CakemailApiClient::Audience, as a Hash
    #   * :list_id (Integer)
    #   * :segment_id (Integer)
    # @param tracking [Hash] Tracking settings for the campaignRequest of type CakemailApiClient::PatchTracking, as a Hash
    #   * :opens (Boolean)
    #   * :clicks_html (Boolean)
    #   * :clicks_text (Boolean)
    #   * :additional_params (String)
    # @param sender [Hash] Sender email and name for the campaignRequest of type CakemailApiClient::SenderAndName, as a Hash
    #   * :id (String)
    #   * :name (String)
    # @param reply_to_email [String] Specify a different reply-to email address than the sender
    # @param content [Hash] Email content of the campaignRequest of type CakemailApiClient::PatchCampaignContent, as a Hash
    #   * :subject (String)
    #   * :html (String)
    #   * :text (String)
    #   * :json (Hash{String => Object})
    #   * :type (CakemailApiClient::ContentType)
    #   * :encoding (CakemailApiClient::Encoding)
    #   * :default_unsubscribe_link (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::PatchCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.patch_campaign(campaign_id: 1)
    def patch_campaign(campaign_id:, account_id: nil, name: nil, audience: nil, tracking: nil, sender: nil,
                       reply_to_email: nil, content: nil, request_options: nil)
      Async do
        response = @request_client.conn.patch do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = {
            **(request_options&.additional_body_parameters || {}),
            name: name,
            audience: audience,
            tracking: tracking,
            sender: sender,
            reply_to_email: reply_to_email,
            content: content
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}"
        end
        CakemailApiClient::PatchCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Render a campaign's HTML and text content with merge tags replaced.
    #  Returns the final content as it would appear to a recipient.
    #
    # @param campaign_id [Integer]
    # @param contact_id [Integer]
    # @param account_id [Integer]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::RenderCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.render_campaign(campaign_id: 1)
    def render_campaign(campaign_id:, contact_id: nil, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "contact_id": contact_id,
            "account_id": account_id
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/render"
        end
        CakemailApiClient::RenderCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Send a test email for a campaign to one or more email addresses.
    #  The test email renders the campaign content exactly as recipients
    #  would see it, including merge tags and tracking links.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param email [String]
    # @param type [CakemailApiClient::TestEmailType]
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SendTestEmailResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.send_test_email(campaign_id: 1, email: "email")
    def send_test_email(campaign_id:, email:, account_id: nil, type: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request_options&.additional_body_parameters || {}), email: email, type: type }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/send-test"
        end
        CakemailApiClient::SendTestEmailResponse.from_json(json_object: response.body)
      end
    end

    # Schedule a campaign for delivery. Optionally specify a date and time
    #  to send. If no date is provided, the campaign is sent immediately.
    #  The account must have a verified mailing address before scheduling.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::ScheduleCampaign, as a Hash
    #   * :date (Integer)
    #   * :html_empty (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ScheduleCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.schedule_campaign(campaign_id: 1, request: {  })
    def schedule_campaign(campaign_id:, request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/schedule"
        end
        CakemailApiClient::ScheduleCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Remove a campaign from the delivery schedule, returning it to draft
    #  status. Only works for campaigns that have not yet started delivering.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ScheduleCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unschedule_campaign(campaign_id: 1)
    def unschedule_campaign(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/unschedule"
        end
        CakemailApiClient::ScheduleCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Change the scheduled delivery date of an already-scheduled campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request [Hash] Request of type CakemailApiClient::ScheduleCampaign, as a Hash
    #   * :date (Integer)
    #   * :html_empty (Boolean)
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ScheduleCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.reschedule_campaign(campaign_id: 1, request: {  })
    def reschedule_campaign(campaign_id:, request:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.body = { **(request || {}), **(request_options&.additional_body_parameters || {}) }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/reschedule"
        end
        CakemailApiClient::ScheduleCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Pause a campaign that is currently delivering. Delivery stops and can
    #  be resumed later with the resume endpoint.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::SuspendCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.suspend_campaign(campaign_id: 1)
    def suspend_campaign(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/suspend"
        end
        CakemailApiClient::SuspendCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Resume delivery of a previously suspended campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ResumeCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.resume_campaign(campaign_id: 1)
    def resume_campaign(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/resume"
        end
        CakemailApiClient::ResumeCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Cancel a campaign that is scheduled or currently delivering. Unlike
    #  suspend, a canceled campaign cannot be resumed.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CancelCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.cancel_campaign(campaign_id: 1)
    def cancel_campaign(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/cancel"
        end
        CakemailApiClient::CancelCampaignResponse.from_json(json_object: response.body)
      end
    end

    # You can only delete a campaign when the status is draft. However, if you want to
    #  remove a campaign from your list of active campaigns, you can archive it.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.archive_campaign(campaign_id: 1)
    def archive_campaign(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/archive"
        end
        CakemailApiClient::ArchiveCampaignResponse.from_json(json_object: response.body)
      end
    end

    # Restore a previously archived campaign back to the active campaign list.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::ArchiveCampaignResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.unarchive_campaign(campaign_id: 1)
    def unarchive_campaign(campaign_id:, account_id: nil, request_options: nil)
      Async do
        response = @request_client.conn.post do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = { **(request_options&.additional_query_parameters || {}), "account_id": account_id }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/unarchive"
        end
        CakemailApiClient::ArchiveCampaignResponse.from_json(json_object: response.body)
      end
    end

    # List all saved revisions of a campaign's content. Each revision
    #  captures a snapshot of the campaign at a point in time.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::CampaignRevisionsResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.get_campaign_revisions(campaign_id: 1)
    def get_campaign_revisions(campaign_id:, account_id: nil, page: nil, per_page: nil, with_count: nil,
                               request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/revisions"
        end
        CakemailApiClient::CampaignRevisionsResponse.from_json(json_object: response.body)
      end
    end

    # List all tracked links in a campaign.
    #
    # @param campaign_id [Integer]
    # @param account_id [Integer] Optional Account ID to be used for the request
    # @param page [Integer]
    # @param per_page [Integer]
    # @param with_count [Boolean] Include count in the response
    # @param request_options [CakemailApiClient::RequestOptions]
    # @return [CakemailApiClient::LinksResponse]
    # @example
    #  api = CakemailApiClient::Client.new(
    #    environment: Environment::DEFAULT,
    #    base_url: "https://api.example.com",
    #    token: "YOUR_AUTH_TOKEN"
    #  )
    #  api.list_links(campaign_id: 1)
    def list_links(campaign_id:, account_id: nil, page: nil, per_page: nil, with_count: nil, request_options: nil)
      Async do
        response = @request_client.conn.get do |req|
          req.options.timeout = request_options.timeout_in_seconds unless request_options&.timeout_in_seconds.nil?
          req.headers["Authorization"] = request_options.token unless request_options&.token.nil?
          req.headers = { **req.headers, **(request_options&.additional_headers || {}) }.compact
          req.params = {
            **(request_options&.additional_query_parameters || {}),
            "account_id": account_id,
            "page": page,
            "per_page": per_page,
            "with_count": with_count
          }.compact
          req.url "#{@request_client.get_url(request_options: request_options)}/campaigns/#{campaign_id}/links"
        end
        CakemailApiClient::LinksResponse.from_json(json_object: response.body)
      end
    end
  end
end
