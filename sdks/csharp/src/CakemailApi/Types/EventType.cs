using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<EventType>))]
public enum EventType
{
    [EnumMember(Value = "Account.Created")]
    AccountCreated,

    [EnumMember(Value = "Account.Updated")]
    AccountUpdated,

    [EnumMember(Value = "Account.Confirmed")]
    AccountConfirmed,

    [EnumMember(Value = "Account.Deleted")]
    AccountDeleted,

    [EnumMember(Value = "Contact.Added")]
    ContactAdded,

    [EnumMember(Value = "Contact.Updated")]
    ContactUpdated,

    [EnumMember(Value = "Contact.Removed")]
    ContactRemoved,

    [EnumMember(Value = "Contact.Tagged")]
    ContactTagged,

    [EnumMember(Value = "Contact.Untagged")]
    ContactUntagged,

    [EnumMember(Value = "ContactsExport.Created")]
    ContactsExportCreated,

    [EnumMember(Value = "ContactsExport.Deleted")]
    ContactsExportDeleted,

    [EnumMember(Value = "Campaign.Canceled")]
    CampaignCanceled,

    [EnumMember(Value = "Campaign.Created")]
    CampaignCreated,

    [EnumMember(Value = "Campaign.Unscheduled")]
    CampaignUnscheduled,

    [EnumMember(Value = "Campaign.Updated")]
    CampaignUpdated,

    [EnumMember(Value = "Campaign.Resumed")]
    CampaignResumed,

    [EnumMember(Value = "Campaign.Scheduled")]
    CampaignScheduled,

    [EnumMember(Value = "Campaign.Suspended")]
    CampaignSuspended,

    [EnumMember(Value = "CampaignLogExport.Created")]
    CampaignLogExportCreated,

    [EnumMember(Value = "Email.Sent")]
    EmailSent,

    [EnumMember(Value = "Email.Opened")]
    EmailOpened,

    [EnumMember(Value = "Email.Clicked")]
    EmailClicked,

    [EnumMember(Value = "Email.Bounced")]
    EmailBounced,

    [EnumMember(Value = "Email.ReportedAsSpam")]
    EmailReportedAsSpam,

    [EnumMember(Value = "Email.Unsubscribed")]
    EmailUnsubscribed,

    [EnumMember(Value = "Email.GlobalUnsubscribed")]
    EmailGlobalUnsubscribed,

    [EnumMember(Value = "Email.Submitted")]
    EmailSubmitted,

    [EnumMember(Value = "Email.Queued")]
    EmailQueued,

    [EnumMember(Value = "Email.Rejected")]
    EmailRejected,

    [EnumMember(Value = "Email.Processing")]
    EmailProcessing,

    [EnumMember(Value = "Email.Delivered")]
    EmailDelivered,

    [EnumMember(Value = "Email.Error")]
    EmailError,

    [EnumMember(Value = "User.Created")]
    UserCreated,

    [EnumMember(Value = "User.Deleted")]
    UserDeleted,

    [EnumMember(Value = "User.LoggedIn")]
    UserLoggedIn,

    [EnumMember(Value = "User.Updated")]
    UserUpdated,

    [EnumMember(Value = "User.Confirmed")]
    UserConfirmed,

    [EnumMember(Value = "List.Created")]
    ListCreated,

    [EnumMember(Value = "List.Updated")]
    ListUpdated,

    [EnumMember(Value = "List.Deleted")]
    ListDeleted,

    [EnumMember(Value = "ListLogsExport.Created")]
    ListLogsExportCreated,

    [EnumMember(Value = "MFA.RecoveryCodesViewed")]
    MfaRecoveryCodesViewed,

    [EnumMember(Value = "MFA.ChallengeIssued")]
    MfaChallengeIssued,

    [EnumMember(Value = "MFA.ChallengeCompleted")]
    MfaChallengeCompleted,

    [EnumMember(Value = "MFA.MethodAdded")]
    MfaMethodAdded,

    [EnumMember(Value = "MFA.MethodActivated")]
    MfaMethodActivated,

    [EnumMember(Value = "MFA.MethodDeleted")]
    MfaMethodDeleted,

    [EnumMember(Value = "Segment.Created")]
    SegmentCreated,

    [EnumMember(Value = "Segment.Updated")]
    SegmentUpdated,

    [EnumMember(Value = "Segment.Deleted")]
    SegmentDeleted,

    [EnumMember(Value = "Sender.Created")]
    SenderCreated,

    [EnumMember(Value = "Sender.Updated")]
    SenderUpdated,

    [EnumMember(Value = "Sender.Deleted")]
    SenderDeleted,

    [EnumMember(Value = "Sender.Confirmed")]
    SenderConfirmed,

    [EnumMember(Value = "Sender.ConfirmationEmailSent")]
    SenderConfirmationEmailSent,

    [EnumMember(Value = "SuppressedEmail.Added")]
    SuppressedEmailAdded,

    [EnumMember(Value = "SuppressedEmail.Removed")]
    SuppressedEmailRemoved,

    [EnumMember(Value = "SuppressedEmailsExport.Created")]
    SuppressedEmailsExportCreated,

    [EnumMember(Value = "SuppressedEmailsExport.Deleted")]
    SuppressedEmailsExportDeleted,
}
