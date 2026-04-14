# frozen_string_literal: true

require_relative "environment"
require_relative "types_export"
require_relative "requests"
require_relative "cakemail_api_client/account/client"
require_relative "cakemail_api_client/action/client"
require_relative "cakemail_api_client/campaign/client"
require_relative "cakemail_api_client/campaign_blueprint/client"
require_relative "cakemail_api_client/contact/client"
require_relative "cakemail_api_client/custom_attribute/client"
require_relative "cakemail_api_client/dkim/client"
require_relative "cakemail_api_client/domain/client"
require_relative "cakemail_api_client/transactional_email/client"
require_relative "cakemail_api_client/email_api/client"
require_relative "cakemail_api_client/form/client"
require_relative "cakemail_api_client/links/client"
require_relative "cakemail_api_client/list/client"
require_relative "cakemail_api_client/log/client"
require_relative "cakemail_api_client/logo/client"
require_relative "cakemail_api_client/segment/client"
require_relative "cakemail_api_client/sender/client"
require_relative "cakemail_api_client/interest/client"
require_relative "cakemail_api_client/task/client"
require_relative "cakemail_api_client/template/client"
require_relative "cakemail_api_client/report/client"
require_relative "cakemail_api_client/suppressed_email/client"
require_relative "cakemail_api_client/token/client"
require_relative "cakemail_api_client/user/client"
require_relative "cakemail_api_client/sub_account/client"
require_relative "cakemail_api_client/workflow/client"
require_relative "cakemail_api_client/workflow_blueprint/client"
require_relative "cakemail_api_client/system_email/client"
require_relative "cakemail_api_client/webhook/client"
require_relative "cakemail_api_client/tags/client"

module CakemailApiClient
  class Client
    # @return [CakemailApiClient::AccountClient]
    attr_reader :account
    # @return [CakemailApiClient::ActionClient]
    attr_reader :action
    # @return [CakemailApiClient::CampaignClient]
    attr_reader :campaign
    # @return [CakemailApiClient::CampaignBlueprintClient]
    attr_reader :campaign_blueprint
    # @return [CakemailApiClient::ContactClient]
    attr_reader :contact
    # @return [CakemailApiClient::CustomAttributeClient]
    attr_reader :custom_attribute
    # @return [CakemailApiClient::DkimClient]
    attr_reader :dkim
    # @return [CakemailApiClient::DomainClient]
    attr_reader :domain
    # @return [CakemailApiClient::TransactionalEmailClient]
    attr_reader :transactional_email
    # @return [CakemailApiClient::EmailApiClient]
    attr_reader :email_api
    # @return [CakemailApiClient::FormClient]
    attr_reader :form
    # @return [CakemailApiClient::LinksClient]
    attr_reader :links
    # @return [CakemailApiClient::ListClient]
    attr_reader :list
    # @return [CakemailApiClient::LogClient]
    attr_reader :log
    # @return [CakemailApiClient::LogoClient]
    attr_reader :logo
    # @return [CakemailApiClient::SegmentClient]
    attr_reader :segment
    # @return [CakemailApiClient::SenderClient]
    attr_reader :sender
    # @return [CakemailApiClient::InterestClient]
    attr_reader :interest
    # @return [CakemailApiClient::TaskClient]
    attr_reader :task
    # @return [CakemailApiClient::TemplateClient]
    attr_reader :template
    # @return [CakemailApiClient::ReportClient]
    attr_reader :report
    # @return [CakemailApiClient::SuppressedEmailClient]
    attr_reader :suppressed_email
    # @return [CakemailApiClient::TokenClient]
    attr_reader :token
    # @return [CakemailApiClient::UserClient]
    attr_reader :user
    # @return [CakemailApiClient::SubAccountClient]
    attr_reader :sub_account
    # @return [CakemailApiClient::WorkflowClient]
    attr_reader :workflow
    # @return [CakemailApiClient::WorkflowBlueprintClient]
    attr_reader :workflow_blueprint
    # @return [CakemailApiClient::SystemEmailClient]
    attr_reader :system_email
    # @return [CakemailApiClient::WebhookClient]
    attr_reader :webhook
    # @return [CakemailApiClient::TagsClient]
    attr_reader :tags

    # @param environment [CakemailApiClient::Environment]
    # @param base_url [String]
    # @param max_retries [Long] The number of times to retry a failed request, defaults to 2.
    # @param timeout_in_seconds [Long]
    # @param token [String]
    # @return [CakemailApiClient::Client]
    def initialize(token:, environment: Environment::DEFAULT, base_url: nil, max_retries: nil, timeout_in_seconds: nil)
      @request_client = CakemailApiClient::RequestClient.new(
        environment: environment,
        base_url: base_url,
        max_retries: max_retries,
        timeout_in_seconds: timeout_in_seconds,
        token: token
      )
      @account = CakemailApiClient::AccountClient.new(request_client: @request_client)
      @action = CakemailApiClient::ActionClient.new(request_client: @request_client)
      @campaign = CakemailApiClient::CampaignClient.new(request_client: @request_client)
      @campaign_blueprint = CakemailApiClient::CampaignBlueprintClient.new(request_client: @request_client)
      @contact = CakemailApiClient::ContactClient.new(request_client: @request_client)
      @custom_attribute = CakemailApiClient::CustomAttributeClient.new(request_client: @request_client)
      @dkim = CakemailApiClient::DkimClient.new(request_client: @request_client)
      @domain = CakemailApiClient::DomainClient.new(request_client: @request_client)
      @transactional_email = CakemailApiClient::TransactionalEmailClient.new(request_client: @request_client)
      @email_api = CakemailApiClient::EmailApiClient.new(request_client: @request_client)
      @form = CakemailApiClient::FormClient.new(request_client: @request_client)
      @links = CakemailApiClient::LinksClient.new(request_client: @request_client)
      @list = CakemailApiClient::ListClient.new(request_client: @request_client)
      @log = CakemailApiClient::LogClient.new(request_client: @request_client)
      @logo = CakemailApiClient::LogoClient.new(request_client: @request_client)
      @segment = CakemailApiClient::SegmentClient.new(request_client: @request_client)
      @sender = CakemailApiClient::SenderClient.new(request_client: @request_client)
      @interest = CakemailApiClient::InterestClient.new(request_client: @request_client)
      @task = CakemailApiClient::TaskClient.new(request_client: @request_client)
      @template = CakemailApiClient::TemplateClient.new(request_client: @request_client)
      @report = CakemailApiClient::ReportClient.new(request_client: @request_client)
      @suppressed_email = CakemailApiClient::SuppressedEmailClient.new(request_client: @request_client)
      @token = CakemailApiClient::TokenClient.new(request_client: @request_client)
      @user = CakemailApiClient::UserClient.new(request_client: @request_client)
      @sub_account = CakemailApiClient::SubAccountClient.new(request_client: @request_client)
      @workflow = CakemailApiClient::WorkflowClient.new(request_client: @request_client)
      @workflow_blueprint = CakemailApiClient::WorkflowBlueprintClient.new(request_client: @request_client)
      @system_email = CakemailApiClient::SystemEmailClient.new(request_client: @request_client)
      @webhook = CakemailApiClient::WebhookClient.new(request_client: @request_client)
      @tags = CakemailApiClient::TagsClient.new(request_client: @request_client)
    end
  end

  class AsyncClient
    # @return [CakemailApiClient::AsyncAccountClient]
    attr_reader :account
    # @return [CakemailApiClient::AsyncActionClient]
    attr_reader :action
    # @return [CakemailApiClient::AsyncCampaignClient]
    attr_reader :campaign
    # @return [CakemailApiClient::AsyncCampaignBlueprintClient]
    attr_reader :campaign_blueprint
    # @return [CakemailApiClient::AsyncContactClient]
    attr_reader :contact
    # @return [CakemailApiClient::AsyncCustomAttributeClient]
    attr_reader :custom_attribute
    # @return [CakemailApiClient::AsyncDkimClient]
    attr_reader :dkim
    # @return [CakemailApiClient::AsyncDomainClient]
    attr_reader :domain
    # @return [CakemailApiClient::AsyncTransactionalEmailClient]
    attr_reader :transactional_email
    # @return [CakemailApiClient::AsyncEmailApiClient]
    attr_reader :email_api
    # @return [CakemailApiClient::AsyncFormClient]
    attr_reader :form
    # @return [CakemailApiClient::AsyncLinksClient]
    attr_reader :links
    # @return [CakemailApiClient::AsyncListClient]
    attr_reader :list
    # @return [CakemailApiClient::AsyncLogClient]
    attr_reader :log
    # @return [CakemailApiClient::AsyncLogoClient]
    attr_reader :logo
    # @return [CakemailApiClient::AsyncSegmentClient]
    attr_reader :segment
    # @return [CakemailApiClient::AsyncSenderClient]
    attr_reader :sender
    # @return [CakemailApiClient::AsyncInterestClient]
    attr_reader :interest
    # @return [CakemailApiClient::AsyncTaskClient]
    attr_reader :task
    # @return [CakemailApiClient::AsyncTemplateClient]
    attr_reader :template
    # @return [CakemailApiClient::AsyncReportClient]
    attr_reader :report
    # @return [CakemailApiClient::AsyncSuppressedEmailClient]
    attr_reader :suppressed_email
    # @return [CakemailApiClient::AsyncTokenClient]
    attr_reader :token
    # @return [CakemailApiClient::AsyncUserClient]
    attr_reader :user
    # @return [CakemailApiClient::AsyncSubAccountClient]
    attr_reader :sub_account
    # @return [CakemailApiClient::AsyncWorkflowClient]
    attr_reader :workflow
    # @return [CakemailApiClient::AsyncWorkflowBlueprintClient]
    attr_reader :workflow_blueprint
    # @return [CakemailApiClient::AsyncSystemEmailClient]
    attr_reader :system_email
    # @return [CakemailApiClient::AsyncWebhookClient]
    attr_reader :webhook
    # @return [CakemailApiClient::AsyncTagsClient]
    attr_reader :tags

    # @param environment [CakemailApiClient::Environment]
    # @param base_url [String]
    # @param max_retries [Long] The number of times to retry a failed request, defaults to 2.
    # @param timeout_in_seconds [Long]
    # @param token [String]
    # @return [CakemailApiClient::AsyncClient]
    def initialize(token:, environment: Environment::DEFAULT, base_url: nil, max_retries: nil, timeout_in_seconds: nil)
      @async_request_client = CakemailApiClient::AsyncRequestClient.new(
        environment: environment,
        base_url: base_url,
        max_retries: max_retries,
        timeout_in_seconds: timeout_in_seconds,
        token: token
      )
      @account = CakemailApiClient::AsyncAccountClient.new(request_client: @async_request_client)
      @action = CakemailApiClient::AsyncActionClient.new(request_client: @async_request_client)
      @campaign = CakemailApiClient::AsyncCampaignClient.new(request_client: @async_request_client)
      @campaign_blueprint = CakemailApiClient::AsyncCampaignBlueprintClient.new(request_client: @async_request_client)
      @contact = CakemailApiClient::AsyncContactClient.new(request_client: @async_request_client)
      @custom_attribute = CakemailApiClient::AsyncCustomAttributeClient.new(request_client: @async_request_client)
      @dkim = CakemailApiClient::AsyncDkimClient.new(request_client: @async_request_client)
      @domain = CakemailApiClient::AsyncDomainClient.new(request_client: @async_request_client)
      @transactional_email = CakemailApiClient::AsyncTransactionalEmailClient.new(request_client: @async_request_client)
      @email_api = CakemailApiClient::AsyncEmailApiClient.new(request_client: @async_request_client)
      @form = CakemailApiClient::AsyncFormClient.new(request_client: @async_request_client)
      @links = CakemailApiClient::AsyncLinksClient.new(request_client: @async_request_client)
      @list = CakemailApiClient::AsyncListClient.new(request_client: @async_request_client)
      @log = CakemailApiClient::AsyncLogClient.new(request_client: @async_request_client)
      @logo = CakemailApiClient::AsyncLogoClient.new(request_client: @async_request_client)
      @segment = CakemailApiClient::AsyncSegmentClient.new(request_client: @async_request_client)
      @sender = CakemailApiClient::AsyncSenderClient.new(request_client: @async_request_client)
      @interest = CakemailApiClient::AsyncInterestClient.new(request_client: @async_request_client)
      @task = CakemailApiClient::AsyncTaskClient.new(request_client: @async_request_client)
      @template = CakemailApiClient::AsyncTemplateClient.new(request_client: @async_request_client)
      @report = CakemailApiClient::AsyncReportClient.new(request_client: @async_request_client)
      @suppressed_email = CakemailApiClient::AsyncSuppressedEmailClient.new(request_client: @async_request_client)
      @token = CakemailApiClient::AsyncTokenClient.new(request_client: @async_request_client)
      @user = CakemailApiClient::AsyncUserClient.new(request_client: @async_request_client)
      @sub_account = CakemailApiClient::AsyncSubAccountClient.new(request_client: @async_request_client)
      @workflow = CakemailApiClient::AsyncWorkflowClient.new(request_client: @async_request_client)
      @workflow_blueprint = CakemailApiClient::AsyncWorkflowBlueprintClient.new(request_client: @async_request_client)
      @system_email = CakemailApiClient::AsyncSystemEmailClient.new(request_client: @async_request_client)
      @webhook = CakemailApiClient::AsyncWebhookClient.new(request_client: @async_request_client)
      @tags = CakemailApiClient::AsyncTagsClient.new(request_client: @async_request_client)
    end
  end
end
