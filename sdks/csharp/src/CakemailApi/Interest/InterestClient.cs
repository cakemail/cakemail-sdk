using System.Net.Http;
using System.Text.Json;
using System.Threading;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public partial class InterestClient
{
    private RawClient _client;

    internal InterestClient(RawClient client)
    {
        _client = client;
    }

    /// <summary>
    /// List all interests defined for the account.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Interest.ListInterestsAsync(1, new ListInterestsRequest());
    /// </code>
    /// </example>
    public async Task<InterestsResponse> ListInterestsAsync(
        int listId,
        ListInterestsRequest request,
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
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = $"lists/{listId}/interests",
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
                return JsonUtils.Deserialize<InterestsResponse>(responseBody)!;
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
    /// Create a new interest category.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Interest.CreateInterestAsync(1, new InterestCreate { Name = "name" });
    /// </code>
    /// </example>
    public async Task<InterestCreatedResponse> CreateInterestAsync(
        int listId,
        InterestCreate request,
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
            { "alias", request.Alias },
        };
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Post,
                Path = $"lists/{listId}/interests",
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
                return JsonUtils.Deserialize<InterestCreatedResponse>(responseBody)!;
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
    /// Retrieve the details of an interest.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Interest.GetInterestAsync(1, "interest_name", new GetInterestRequest());
    /// </code>
    /// </example>
    public async Task<InterestResponse> GetInterestAsync(
        int listId,
        string interestName,
        GetInterestRequest request,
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
                Path = $"lists/{listId}/interests/{interestName}",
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
                return JsonUtils.Deserialize<InterestResponse>(responseBody)!;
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
    /// Delete an interest. Contacts that had this interest will have it removed.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Interest.DeleteInterestAsync(1, "interest_name", new DeleteInterestRequest());
    /// </code>
    /// </example>
    public async Task<InterestDeletedResponse> DeleteInterestAsync(
        int listId,
        string interestName,
        DeleteInterestRequest request,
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
                Path = $"lists/{listId}/interests/{interestName}",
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
                return JsonUtils.Deserialize<InterestDeletedResponse>(responseBody)!;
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
    /// Update an interest's name.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Interest.PatchInterestAsync(1, "interest_name", new InterestPatch());
    /// </code>
    /// </example>
    public async Task<InterestPatchedResponse> PatchInterestAsync(
        int listId,
        string interestName,
        InterestPatch request,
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
            { "alias", request.Alias },
        };
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethodExtensions.Patch,
                Path = $"lists/{listId}/interests/{interestName}",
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
                return JsonUtils.Deserialize<InterestPatchedResponse>(responseBody)!;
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
