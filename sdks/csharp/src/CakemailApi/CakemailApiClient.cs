using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public partial class CakemailApiClient
{
    private RawClient _client;

    public CakemailApiClient(string token, ClientOptions? clientOptions = null)
    {
        var defaultHeaders = new Headers(
            new Dictionary<string, string>()
            {
                { "X-Fern-Language", "C#" },
                { "X-Fern-SDK-Name", "CakemailApi" },
                { "X-Fern-SDK-Version", Version.Current },
            }
        );
        clientOptions ??= new ClientOptions();
        foreach (var header in defaultHeaders)
        {
            if (!clientOptions.Headers.ContainsKey(header.Key))
            {
                clientOptions.Headers[header.Key] = header.Value;
            }
        }
        _client = new RawClient(clientOptions);
        Account = new AccountClient(_client);
        Action = new ActionClient(_client);
        Campaign = new CampaignClient(_client);
        CampaignBlueprint = new CampaignBlueprintClient(_client);
        Contact = new ContactClient(_client);
        CustomAttribute = new CustomAttributeClient(_client);
        Dkim = new DkimClient(_client);
        Domain = new DomainClient(_client);
        TransactionalEmail = new TransactionalEmailClient(_client);
        EmailApi = new EmailApiClient(_client);
        Form = new FormClient(_client);
        Links = new LinksClient(_client);
        List = new ListClient(_client);
        Log = new LogClient(_client);
        Logo = new LogoClient(_client);
        Segment = new SegmentClient(_client);
        Sender = new SenderClient(_client);
        Interest = new InterestClient(_client);
        Task = new TaskClient(_client);
        Template = new TemplateClient(_client);
        Report = new ReportClient(_client);
        SuppressedEmail = new SuppressedEmailClient(_client);
        Token = new TokenClient(_client);
        User = new UserClient(_client);
        SubAccount = new SubAccountClient(_client);
        Workflow = new WorkflowClient(_client);
        WorkflowBlueprint = new WorkflowBlueprintClient(_client);
        SystemEmail = new SystemEmailClient(_client);
        Webhook = new WebhookClient(_client);
        Tags = new TagsClient(_client);
    }

    public AccountClient Account { get; init; }

    public ActionClient Action { get; init; }

    public CampaignClient Campaign { get; init; }

    public CampaignBlueprintClient CampaignBlueprint { get; init; }

    public ContactClient Contact { get; init; }

    public CustomAttributeClient CustomAttribute { get; init; }

    public DkimClient Dkim { get; init; }

    public DomainClient Domain { get; init; }

    public TransactionalEmailClient TransactionalEmail { get; init; }

    public EmailApiClient EmailApi { get; init; }

    public FormClient Form { get; init; }

    public LinksClient Links { get; init; }

    public ListClient List { get; init; }

    public LogClient Log { get; init; }

    public LogoClient Logo { get; init; }

    public SegmentClient Segment { get; init; }

    public SenderClient Sender { get; init; }

    public InterestClient Interest { get; init; }

    public TaskClient Task { get; init; }

    public TemplateClient Template { get; init; }

    public ReportClient Report { get; init; }

    public SuppressedEmailClient SuppressedEmail { get; init; }

    public TokenClient Token { get; init; }

    public UserClient User { get; init; }

    public SubAccountClient SubAccount { get; init; }

    public WorkflowClient Workflow { get; init; }

    public WorkflowBlueprintClient WorkflowBlueprint { get; init; }

    public SystemEmailClient SystemEmail { get; init; }

    public WebhookClient Webhook { get; init; }

    public TagsClient Tags { get; init; }
}
