using System.Net.Http;
using System.Text.Json;
using System.Threading;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public partial class SenderClient
{
    private RawClient _client;

    internal SenderClient(RawClient client)
    {
        _client = client;
    }

    /// <summary>
    /// List all sender identities configured for the account,
    /// including their confirmation status.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Sender.ListSendersAsync(new ListSendersRequest());
    /// </code>
    /// </example>
    public async Task<SendersResponse> ListSendersAsync(
        ListSendersRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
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
        if (request.Sort != null)
        {
            _query["sort"] = request.Sort;
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = "brands/default/senders",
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
                return JsonUtils.Deserialize<SendersResponse>(responseBody)!;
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
    /// Add a new sender identity. A confirmation email is sent to the
    /// specified email address. The sender cannot be used until the
    /// email is confirmed.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Sender.CreateSenderAsync(new CreateSender { Name = "name", Email = "email" });
    /// </code>
    /// </example>
    public async Task<CreateSenderResponse> CreateSenderAsync(
        CreateSender request,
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
            { "name", request.Name },
            { "email", request.Email },
            { "language", request.Language },
        };
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Post,
                Path = "brands/default/senders",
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
                return JsonUtils.Deserialize<CreateSenderResponse>(responseBody)!;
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
    /// Retrieve the details of a sender identity,
    /// including name, email, and confirmation status.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Sender.GetSenderAsync("sender_id", new GetSenderRequest());
    /// </code>
    /// </example>
    public async Task<SenderResponse> GetSenderAsync(
        string senderId,
        GetSenderRequest request,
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
                Path = $"brands/default/senders/{senderId}",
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
                return JsonUtils.Deserialize<SenderResponse>(responseBody)!;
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
    /// Delete a sender identity. Senders currently in use
    /// by active campaigns cannot be deleted.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Sender.DeleteSenderAsync("sender_id", new DeleteSenderRequest());
    /// </code>
    /// </example>
    public async Task<DeleteSenderResponse> DeleteSenderAsync(
        string senderId,
        DeleteSenderRequest request,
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
                Method = HttpMethod.Delete,
                Path = $"brands/default/senders/{senderId}",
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
                return JsonUtils.Deserialize<DeleteSenderResponse>(responseBody)!;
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
    /// Update a sender's name. Changing the email address
    /// requires creating a new sender.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Sender.PatchSenderAsync("sender_id", new UpdateSender());
    /// </code>
    /// </example>
    public async Task<PatchSenderResponse> PatchSenderAsync(
        string senderId,
        UpdateSender request,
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
            { "name", request.Name },
            { "language", request.Language },
        };
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethodExtensions.Patch,
                Path = $"brands/default/senders/{senderId}",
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
                return JsonUtils.Deserialize<PatchSenderResponse>(responseBody)!;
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
    /// Confirm a sender's email address using the token
    /// received in the confirmation email.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Sender.ConfirmSenderAsync(new ConfirmSender { ConfirmationId = "confirmation_id" });
    /// </code>
    /// </example>
    public async Task<ConfirmSenderResponse> ConfirmSenderAsync(
        ConfirmSender request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Post,
                Path = "brands/default/senders/confirm-email",
                Body = request,
                Options = options,
            },
            cancellationToken
        );
        var responseBody = await response.Raw.Content.ReadAsStringAsync();
        if (response.StatusCode is >= 200 and < 400)
        {
            try
            {
                return JsonUtils.Deserialize<ConfirmSenderResponse>(responseBody)!;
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
    /// Resend the confirmation email for an unconfirmed sender.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Sender.ResendConfirmationEmailAsync("sender_id", new ResendConfirmationEmailRequest());
    /// </code>
    /// </example>
    public async Task<ResendConfirmationEmailResponse> ResendConfirmationEmailAsync(
        string senderId,
        ResendConfirmationEmailRequest request,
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
                Method = HttpMethod.Post,
                Path = $"brands/default/senders/{senderId}/resend-confirmation-email",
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
                return JsonUtils.Deserialize<ResendConfirmationEmailResponse>(responseBody)!;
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
