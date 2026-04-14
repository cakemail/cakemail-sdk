# frozen_string_literal: true

module CakemailApiClient
  class LogType
    BOUNCE = "bounce"
    CLICKTHRU = "clickthru"
    SENT = "sent"
    OPEN = "open"
    UNSUBSCRIBE = "unsubscribe"
    RESUBSCRIBE = "resubscribe"
    SPAM = "spam"
    GLOBAL_UNSUBSCRIBE = "global_unsubscribe"
    ALL = "all"
  end
end
