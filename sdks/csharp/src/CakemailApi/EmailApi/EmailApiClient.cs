using System.Net.Http;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public partial class EmailApiClient
{
    private RawClient _client;

    internal EmailApiClient(RawClient client)
    {
        _client = client;
    }

    /// <summary>
    /// Submit an email to be sent.
    ///
    /// Email status lifecycle:
    /// - `submitted`: Email has been submitted to the API using this endpoint.
    /// - `queued`: Email has been queued for delivery.
    /// - `delivered`: Email has been successfully delivered.
    /// - `rejected`: Email has been rejected by the API.  See the `reason` in `metadata` for more information.
    /// - `error`: Email has encountered an error.  See the `error` in `metadata` for more information.
    /// - `open`: Email has been opened.
    /// - `click`: Email has been clicked.
    /// - `bounce`: Email has bounced.
    /// - `spam`: Email has been marked as spam.
    /// - `unsubscribe`: Email has been unsubscribed.
    /// - `global_unsubscribe`: Email has been globally unsubscribed (suppressed by user request).
    /// </summary>
    /// <example>
    /// <code>
    /// await client.EmailApi.SubmitEmailAsync(
    ///     new SubmitEmail
    ///     {
    ///         Sender = new SenderAndName { Id = "id" },
    ///         Content = new EmailApiEmailContent { Subject = "subject" },
    ///     }
    /// );
    /// </code>
    /// </example>
    public async Task<SubmitEmailResponse> SubmitEmailAsync(
        SubmitEmail request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.AccountId != null)
        {
            _query["account_id"] = request.AccountId.ToString();
        }
        var requestBody = new Dictionary<string, object>()
        {
            { "sender", request.Sender },
            { "content", request.Content },
            { "email", request.Email },
            { "list_id", request.ListId },
            { "contact_id", request.ContactId },
            { "tags", request.Tags },
            { "tracking", request.Tracking },
            { "additional_headers", request.AdditionalHeaders },
            { "without_list_management", request.WithoutListManagement },
            { "email_attachment", request.EmailAttachment },
            { "attachment", request.Attachment },
        };
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Post,
                Path = "v2/emails",
                Body = requestBody,
                Query = _query,
                Options = options,
            },
            cancellationToken
        );
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        if (response.StatusCode is >= 200 and < 400)
        {
            try
            {
                return JsonUtils.Deserialize<SubmitEmailResponse>(responseBody)!;
            }
            catch (JsonException e)
            {
                throw new CakemailApiException("Failed to deserialize response", e);
            }
        }

        try
        {
            switch (response.StatusCode)
            {
                case 400:
                    throw new BadRequestError(
                        JsonUtils.Deserialize<HttpBadRequestError>(responseBody)
                    );
                case 422:
                    throw new UnprocessableEntityError(
                        JsonUtils.Deserialize<HttpValidationError>(responseBody)
                    );
                case 500:
                    throw new InternalServerError(
                        JsonUtils.Deserialize<HttpInternalServerError>(responseBody)
                    );
            }
        }
        catch (JsonException)
        {
            // unable to map error response, throwing generic error
        }
        throw new CakemailApiApiException(
            $"Error with status code {response.StatusCode}",
            response.StatusCode,
            responseBody
        );
    }

    /// <summary>
    /// Retrieve the details and current status of a previously submitted
    /// email, including delivery events, timestamps, and rendered content URL.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.EmailApi.ShowEmailAsync("email_id", new ShowEmailRequest());
    /// </code>
    /// </example>
    public async Task<GetEmailResponse> ShowEmailAsync(
        string emailId,
        ShowEmailRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.AccountId != null)
        {
            _query["account_id"] = request.AccountId.ToString();
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = $"v2/emails/{emailId}",
                Query = _query,
                Options = options,
            },
            cancellationToken
        );
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        if (response.StatusCode is >= 200 and < 400)
        {
            try
            {
                return JsonUtils.Deserialize<GetEmailResponse>(responseBody)!;
            }
            catch (JsonException e)
            {
                throw new CakemailApiException("Failed to deserialize response", e);
            }
        }

        try
        {
            switch (response.StatusCode)
            {
                case 400:
                    throw new BadRequestError(
                        JsonUtils.Deserialize<HttpBadRequestError>(responseBody)
                    );
                case 422:
                    throw new UnprocessableEntityError(
                        JsonUtils.Deserialize<HttpValidationError>(responseBody)
                    );
                case 500:
                    throw new InternalServerError(
                        JsonUtils.Deserialize<HttpInternalServerError>(responseBody)
                    );
            }
        }
        catch (JsonException)
        {
            // unable to map error response, throwing generic error
        }
        throw new CakemailApiApiException(
            $"Error with status code {response.StatusCode}",
            response.StatusCode,
            responseBody
        );
    }

    /// <summary>
    /// Render the HTML content of a submitted email. By default returns the
    /// final rendered version with merge tags replaced. Use `as_submitted`
    /// to see the original content before rendering.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.EmailApi.RenderEmailAsync("email_id", new RenderEmailRequest());
    /// </code>
    /// </example>
    public async Task RenderEmailAsync(
        string emailId,
        RenderEmailRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.AsSubmitted != null)
        {
            _query["as_submitted"] = request.AsSubmitted.ToString();
        }
        if (request.Tracking != null)
        {
            _query["tracking"] = request.Tracking.ToString();
        }
        if (request.AccountId != null)
        {
            _query["account_id"] = request.AccountId.ToString();
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = $"v2/emails/{emailId}/render",
                Query = _query,
                Options = options,
            },
            cancellationToken
        );
        if (response.StatusCode is >= 200 and < 400)
        {
            return;
        }
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        try
        {
            switch (response.StatusCode)
            {
                case 400:
                    throw new BadRequestError(
                        JsonUtils.Deserialize<HttpBadRequestError>(responseBody)
                    );
                case 422:
                    throw new UnprocessableEntityError(
                        JsonUtils.Deserialize<HttpValidationError>(responseBody)
                    );
                case 500:
                    throw new InternalServerError(
                        JsonUtils.Deserialize<HttpInternalServerError>(responseBody)
                    );
            }
        }
        catch (JsonException)
        {
            // unable to map error response, throwing generic error
        }
        throw new CakemailApiApiException(
            $"Error with status code {response.StatusCode}",
            response.StatusCode,
            responseBody
        );
    }

    /// <summary>
    /// Email Tags are used to group sent emails into a logical group or category.  This endpoint will return a list of
    /// all the Email Tags that have been created for the account.
    ///
    /// To create a tag, specify its name at send time in the `tags` field of the email object.  If the tag does not exist,
    /// it will be created automatically.
    ///
    /// Use the `type` parameter to filter tags from the `emails` or `events` table, optionally combined with
    /// `start_time`, `end_time`, and a `tags` filter for complex queries.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.EmailApi.ListEmailTagsAsync(new ListEmailTagsRequest { Name = "tag1~~tag" });
    /// </code>
    /// </example>
    public async Task<ListEmailTagsResponse> ListEmailTagsAsync(
        ListEmailTagsRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.Type != null)
        {
            _query["type"] = request.Type.Value.Stringify();
        }
        if (request.StartTime != null)
        {
            _query["start_time"] = request.StartTime.ToString();
        }
        if (request.EndTime != null)
        {
            _query["end_time"] = request.EndTime.ToString();
        }
        if (request.AccountId != null)
        {
            _query["account_id"] = request.AccountId.ToString();
        }
        if (request.Page != null)
        {
            _query["page"] = request.Page.ToString();
        }
        if (request.PerPage != null)
        {
            _query["per_page"] = request.PerPage.ToString();
        }
        if (request.WithCount != null)
        {
            _query["with_count"] = request.WithCount.ToString();
        }
        if (request.Name != null)
        {
            _query["name"] = request.Name;
        }
        if (request.Tags != null)
        {
            _query["tags"] = request.Tags;
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = "email-tags",
                Query = _query,
                Options = options,
            },
            cancellationToken
        );
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        if (response.StatusCode is >= 200 and < 400)
        {
            try
            {
                return JsonUtils.Deserialize<ListEmailTagsResponse>(responseBody)!;
            }
            catch (JsonException e)
            {
                throw new CakemailApiException("Failed to deserialize response", e);
            }
        }

        try
        {
            switch (response.StatusCode)
            {
                case 400:
                    throw new BadRequestError(
                        JsonUtils.Deserialize<HttpBadRequestError>(responseBody)
                    );
                case 422:
                    throw new UnprocessableEntityError(
                        JsonUtils.Deserialize<HttpValidationError>(responseBody)
                    );
                case 500:
                    throw new InternalServerError(
                        JsonUtils.Deserialize<HttpInternalServerError>(responseBody)
                    );
            }
        }
        catch (JsonException)
        {
            // unable to map error response, throwing generic error
        }
        throw new CakemailApiApiException(
            $"Error with status code {response.StatusCode}",
            response.StatusCode,
            responseBody
        );
    }

    /// <summary>
    /// List individual Email API activity events (deliveries, opens, clicks,
    /// bounces, etc.). Filterable by time range, log type, tags, and providers.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.EmailApi.GetEmailApiLogsAsync(new GetEmailApiLogsRequest());
    /// </code>
    /// </example>
    public async Task<EmailApiLogsResponse> GetEmailApiLogsAsync(
        GetEmailApiLogsRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.LogType != null)
        {
            _query["log_type"] = request.LogType.Value.Stringify();
        }
        if (request.EmailId != null)
        {
            _query["email_id"] = request.EmailId;
        }
        if (request.IsoTime != null)
        {
            _query["iso_time"] = request.IsoTime.ToString();
        }
        if (request.AccountId != null)
        {
            _query["account_id"] = request.AccountId.ToString();
        }
        if (request.Page != null)
        {
            _query["page"] = request.Page.ToString();
        }
        if (request.PerPage != null)
        {
            _query["per_page"] = request.PerPage.ToString();
        }
        if (request.StartTime != null)
        {
            _query["start_time"] = request.StartTime.ToString();
        }
        if (request.EndTime != null)
        {
            _query["end_time"] = request.EndTime.ToString();
        }
        if (request.Tags != null)
        {
            _query["tags"] = request.Tags;
        }
        if (request.Providers != null)
        {
            _query["providers"] = request.Providers;
        }
        if (request.Sort != null)
        {
            _query["sort"] = request.Sort;
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = "v2/logs/emails",
                Query = _query,
                Options = options,
            },
            cancellationToken
        );
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        if (response.StatusCode is >= 200 and < 400)
        {
            try
            {
                return JsonUtils.Deserialize<EmailApiLogsResponse>(responseBody)!;
            }
            catch (JsonException e)
            {
                throw new CakemailApiException("Failed to deserialize response", e);
            }
        }

        try
        {
            switch (response.StatusCode)
            {
                case 400:
                    throw new BadRequestError(
                        JsonUtils.Deserialize<HttpBadRequestError>(responseBody)
                    );
                case 422:
                    throw new UnprocessableEntityError(
                        JsonUtils.Deserialize<HttpValidationError>(responseBody)
                    );
                case 500:
                    throw new InternalServerError(
                        JsonUtils.Deserialize<HttpInternalServerError>(responseBody)
                    );
            }
        }
        catch (JsonException)
        {
            // unable to map error response, throwing generic error
        }
        throw new CakemailApiApiException(
            $"Error with status code {response.StatusCode}",
            response.StatusCode,
            responseBody
        );
    }

    /// <summary>
    /// Get a per-email summary of Email API activity, showing each email's
    /// latest status, engagement, and delivery details. Filterable by email
    /// address, status, engagement level, tags, and providers.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.EmailApi.GetEmailApiSummaryAsync(
    ///     new GetEmailApiSummaryRequest { Email = "localpart@domain.com" }
    /// );
    /// </code>
    /// </example>
    public async Task<EmailApiSummaryResponse> GetEmailApiSummaryAsync(
        GetEmailApiSummaryRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.EmailId != null)
        {
            _query["email_id"] = request.EmailId;
        }
        if (request.Engagement != null)
        {
            _query["engagement"] = request.Engagement.Value.Stringify();
        }
        if (request.Status != null)
        {
            _query["status"] = request.Status.Value.Stringify();
        }
        if (request.IsoTime != null)
        {
            _query["iso_time"] = request.IsoTime.ToString();
        }
        if (request.AccountId != null)
        {
            _query["account_id"] = request.AccountId.ToString();
        }
        if (request.Page != null)
        {
            _query["page"] = request.Page.ToString();
        }
        if (request.PerPage != null)
        {
            _query["per_page"] = request.PerPage.ToString();
        }
        if (request.StartTime != null)
        {
            _query["start_time"] = request.StartTime.ToString();
        }
        if (request.EndTime != null)
        {
            _query["end_time"] = request.EndTime.ToString();
        }
        if (request.Tags != null)
        {
            _query["tags"] = request.Tags;
        }
        if (request.Providers != null)
        {
            _query["providers"] = request.Providers;
        }
        if (request.Sort != null)
        {
            _query["sort"] = request.Sort;
        }
        if (request.Email != null)
        {
            _query["email"] = request.Email;
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = "logs/emails-summary",
                Query = _query,
                Options = options,
            },
            cancellationToken
        );
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        if (response.StatusCode is >= 200 and < 400)
        {
            try
            {
                return JsonUtils.Deserialize<EmailApiSummaryResponse>(responseBody)!;
            }
            catch (JsonException e)
            {
                throw new CakemailApiException("Failed to deserialize response", e);
            }
        }

        try
        {
            switch (response.StatusCode)
            {
                case 400:
                    throw new BadRequestError(
                        JsonUtils.Deserialize<HttpBadRequestError>(responseBody)
                    );
                case 422:
                    throw new UnprocessableEntityError(
                        JsonUtils.Deserialize<HttpValidationError>(responseBody)
                    );
                case 500:
                    throw new InternalServerError(
                        JsonUtils.Deserialize<HttpInternalServerError>(responseBody)
                    );
            }
        }
        catch (JsonException)
        {
            // unable to map error response, throwing generic error
        }
        throw new CakemailApiApiException(
            $"Error with status code {response.StatusCode}",
            response.StatusCode,
            responseBody
        );
    }

    /// <summary>
    /// Generate email statistics for the Email API.
    ///
    /// Statistics are aggregated with a minimum granularity of 5 minutes. As a result, the
    /// returned intervals may extend beyond the requested time range. Intervals are always
    /// whole, except for the last interval if the requested end time is the current time.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.EmailApi.GetEmailApiStatsAsync(new GetEmailApiStatsRequest());
    /// </code>
    /// </example>
    public async Task<EmailApiStatsResponse> GetEmailApiStatsAsync(
        GetEmailApiStatsRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.Interval != null)
        {
            _query["interval"] = request.Interval.Value.Stringify();
        }
        if (request.IsoTime != null)
        {
            _query["iso_time"] = request.IsoTime.ToString();
        }
        if (request.AccountId != null)
        {
            _query["account_id"] = request.AccountId.ToString();
        }
        if (request.StartTime != null)
        {
            _query["start_time"] = request.StartTime.ToString();
        }
        if (request.EndTime != null)
        {
            _query["end_time"] = request.EndTime.ToString();
        }
        if (request.Providers != null)
        {
            _query["providers"] = request.Providers;
        }
        if (request.Tags != null)
        {
            _query["tags"] = request.Tags;
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = "v2/reports/emails",
                Query = _query,
                Options = options,
            },
            cancellationToken
        );
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        if (response.StatusCode is >= 200 and < 400)
        {
            try
            {
                return JsonUtils.Deserialize<EmailApiStatsResponse>(responseBody)!;
            }
            catch (JsonException e)
            {
                throw new CakemailApiException("Failed to deserialize response", e);
            }
        }

        try
        {
            switch (response.StatusCode)
            {
                case 400:
                    throw new BadRequestError(
                        JsonUtils.Deserialize<HttpBadRequestError>(responseBody)
                    );
                case 422:
                    throw new UnprocessableEntityError(
                        JsonUtils.Deserialize<HttpValidationError>(responseBody)
                    );
                case 500:
                    throw new InternalServerError(
                        JsonUtils.Deserialize<HttpInternalServerError>(responseBody)
                    );
            }
        }
        catch (JsonException)
        {
            // unable to map error response, throwing generic error
        }
        throw new CakemailApiApiException(
            $"Error with status code {response.StatusCode}",
            response.StatusCode,
            responseBody
        );
    }
}
