using System.Net.Http;
using System.Text.Json;
using System.Threading;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public partial class CustomAttributeClient
{
    private RawClient _client;

    internal CustomAttributeClient(RawClient client)
    {
        _client = client;
    }

    /// <summary>
    /// List all custom attributes defined for the account.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.CustomAttribute.ListCustomAttributesAsync(1, new ListCustomAttributesRequest());
    /// </code>
    /// </example>
    public async Task<CustomAttributesResponse> ListCustomAttributesAsync(
        int listId,
        ListCustomAttributesRequest request,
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
                Path = $"lists/{listId}/custom-attributes",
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
                return JsonUtils.Deserialize<CustomAttributesResponse>(responseBody)!;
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
    /// Define a new custom attribute for contacts.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.CustomAttribute.CreateCustomAttributeAsync(
    ///     1,
    ///     new CreateCustomAttribute { Name = "name", Type = CustomAttributeType.Text }
    /// );
    /// </code>
    /// </example>
    public async Task<CreateAttributeResponse> CreateCustomAttributeAsync(
        int listId,
        CreateCustomAttribute request,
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
            { "type", request.Type },
        };
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Post,
                Path = $"lists/{listId}/custom-attributes",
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
                return JsonUtils.Deserialize<CreateAttributeResponse>(responseBody)!;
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
    /// Retrieve the details of a custom attribute.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.CustomAttribute.GetCustomAttributeAsync(1, "name", new GetCustomAttributeRequest());
    /// </code>
    /// </example>
    public async Task<CustomAttributeResponse> GetCustomAttributeAsync(
        int listId,
        string name,
        GetCustomAttributeRequest request,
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
                Path = $"lists/{listId}/custom-attributes/{name}",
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
                return JsonUtils.Deserialize<CustomAttributeResponse>(responseBody)!;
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
    /// Delete a custom attribute definition. Existing values on contacts are removed.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.CustomAttribute.DeleteCustomAttributeAsync(
    ///     1,
    ///     "name",
    ///     new DeleteCustomAttributeRequest()
    /// );
    /// </code>
    /// </example>
    public async Task<DeleteCustomAttributeResponse> DeleteCustomAttributeAsync(
        int listId,
        string name,
        DeleteCustomAttributeRequest request,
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
                Path = $"lists/{listId}/custom-attributes/{name}",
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
                return JsonUtils.Deserialize<DeleteCustomAttributeResponse>(responseBody)!;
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
