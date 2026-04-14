# frozen_string_literal: true

module CakemailApiClient
  class EmailApiEventType
    SUBMITTED = "submitted"
    PROCESSING = "processing"
    CLICK = "click"
    OPEN = "open"
    BOUNCE = "bounce"
    SPAM = "spam"
    UNSUBSCRIBE = "unsubscribe"
    UNSUBSCRIBE_REASON = "unsubscribe_reason"
    GLOBAL_UNSUBSCRIBE = "global_unsubscribe"
    GLOBAL_UNSUBSCRIBE_REASON = "global_unsubscribe_reason"
    DELIVERED = "delivered"
    REJECTED = "rejected"
    QUEUED = "queued"
    ERROR = "error"
    OTHER = "other"
  end
end
