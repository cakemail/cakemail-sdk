# frozen_string_literal: true

module CakemailApiClient
  # exposed_string = database_string
  class EventTypeResponse
    CLICKTHRU = "clickthru"
    CLICK = "click"
    OPEN = "open"
    BOUNCE = "bounce"
    BOUNCE_AC = "bounce_ac"
    BOUNCE_CR = "bounce_cr"
    BOUNCE_DF = "bounce_df"
    BOUNCE_FM = "bounce_fm"
    BOUNCE_HB = "bounce_hb"
    BOUNCE_MB = "bounce_mb"
    BOUNCE_SB = "bounce_sb"
    BOUNCE_TR = "bounce_tr"
    BOUNCE_AR = "bounce_ar"
    FORWARD = "forward"
    SKIPPED = "skipped"
    SPAM = "spam"
    SUBSCRIBE = "subscribe"
    UNSUBSCRIBE = "unsubscribe"
    VIEW = "view"
    SHARE = "share"
    IN_QUEUE = "in_queue"
    GENERATING = "generating"
    RECEIVED = "received"
    SENT = "sent"
    SCHEDULE = "schedule"
    UPDATE = "update"
    GLOBAL_UNSUBSCRIBE = "global_unsubscribe"
    UNSUB_REASON = "unsub_reason"
    OTHER = "other"
    AUTO_RESPONDER = "auto_responder"
  end
end
