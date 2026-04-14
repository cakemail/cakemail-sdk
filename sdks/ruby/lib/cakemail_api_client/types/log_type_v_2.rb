# frozen_string_literal: true

module CakemailApiClient
  class LogTypeV2
    ALL = "all"
    SUBMITTED = "submitted"
    REJECTED = "rejected"
    ERROR = "error"
    QUEUED = "queued"
    DELIVERED = "delivered"
    OPEN = "open"
    CLICK = "click"
    BOUNCE = "bounce"
    UNSUBSCRIBE = "unsubscribe"
    GLOBAL_UNSUBSCRIBE = "global_unsubscribe"
    SPAM = "spam"
  end
end
