# frozen_string_literal: true

module CakemailApiClient
  class EmailApiSummaryStatus
    SUBMITTED = "submitted"
    DELIVERED = "delivered"
    QUEUED = "queued"
    REJECTED = "rejected"
    ERROR = "error"
    BOUNCED = "bounced"
    SPAM = "spam"
    UNSUBSCRIBED = "unsubscribed"
    GLOBAL_UNSUBSCRIBED = "global_unsubscribed"
    OTHER = "other"
  end
end
