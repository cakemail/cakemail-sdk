using System.Runtime.Serialization;
using System.Text.Json.Serialization;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

[JsonConverter(typeof(StringEnumSerializer<WebhookEventType>))]
public enum WebhookEventType
{
    [EnumMember(Value = "Account.Created")]
    AccountCreated,

    [EnumMember(Value = "Account.Updated")]
    AccountUpdated,

    [EnumMember(Value = "Account.Confirmed")]
    AccountConfirmed,

    [EnumMember(Value = "Account.Deleted")]
    AccountDeleted,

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

    [EnumMember(Value = "User.Created")]
    UserCreated,

    [EnumMember(Value = "User.Deleted")]
    UserDeleted,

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

    [EnumMember(Value = "Contact.Added")]
    ContactAdded,

    [EnumMember(Value = "Contact.Removed")]
    ContactRemoved,

    [EnumMember(Value = "Contact.Updated")]
    ContactUpdated,

    [EnumMember(Value = "Email.Clicked")]
    EmailClicked,

    [EnumMember(Value = "Email.Bounced")]
    EmailBounced,
}
