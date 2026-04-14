using System.Net.Http;
using System.Text.Json;
using System.Threading;
using CakemailApi.Core;
using OneOf;

#nullable enable

namespace CakemailApi;

public partial class TokenClient
{
    private RawClient _client;

    internal TokenClient(RawClient client)
    {
        _client = client;
    }

    /// <summary>
    /// **Authentication**
    ///
    /// The API uses OAuth 2.0 Resource Owner Password Credentials Grant to authenticate
    /// users. This grant type is suitable for clients that have direct access to the
    /// user's credentials. The client sends the user's credentials to the server and
    /// receives an access token and a refresh token in return.
    ///
    /// _Access and Refresh tokens are sensitive data and must be stored securely._
    ///
    /// **Creating a token**
    ///
    /// When the `grant_type` is set to `password`, the endpoint will authenticate the
    /// user using the provided username and password. If the user is authenticated
    /// successfully, the endpoint will generate an access token and a refresh token.
    ///
    /// The access token is used to authenticate requests to other endpoints, while the
    /// refresh token is used to obtain a new access token when the current one expires.
    ///
    /// The refresh token is a long-lived token that can be used to obtain a new access
    /// token when the current one expires. Refresh tokens cannot be used as access
    /// tokens.
    ///
    /// **Multi-Factor Authentication**
    ///
    /// If the user account is protected by multi-factor authentication (MFA), the
    /// endpoint will respond with a `401 Unauthorized` status and include a `challenge`
    /// field in the response body. This field contains a unique identifier. To complete
    /// the token creation, the client must complete the challenge by sending a request
    /// to the `/token/challenge` endpoint.
    ///
    /// **Refreshing a token**
    ///
    /// When the `grant_type` is set to `refresh_token`, the endpoint will refresh the
    /// access token using the provided refresh token.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Token.CreateTokenAsync(new CreateTokenRequest { Body = new BodyCreateToken() });
    /// </code>
    /// </example>
    public async Task<OneOf<TokenResponse, ChallengeResponse>> CreateTokenAsync(
        CreateTokenRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.Version != null)
        {
            _query["version"] = request.Version.Value.Stringify();
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Post,
                Path = "token",
                Body = request.Body,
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
                return JsonUtils.Deserialize<OneOf<TokenResponse, ChallengeResponse>>(
                    responseBody
                )!;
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
                case 401:
                    throw new UnauthorizedError(
                        JsonUtils.Deserialize<HttpUnauthorizedError>(responseBody)
                    );
                case 403:
                    throw new ForbiddenError(
                        JsonUtils.Deserialize<HttpForbiddenError>(responseBody)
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
    /// This endpoint is deprecated.  Please see the "Create or Refresh a Token" endpoint instead.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Token.RefreshTokenAsync(
    ///     new RefreshTokenRequest { Body = new BodyRefreshToken { RefreshToken = "refresh_token" } }
    /// );
    /// </code>
    /// </example>
    public async Task<TokenResponse> RefreshTokenAsync(
        RefreshTokenRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var _query = new Dictionary<string, object>();
        if (request.Version != null)
        {
            _query["version"] = request.Version.Value.Stringify();
        }
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Put,
                Path = "token",
                Body = request.Body,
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
                return JsonUtils.Deserialize<TokenResponse>(responseBody)!;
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
                case 401:
                    throw new UnauthorizedError(
                        JsonUtils.Deserialize<HttpUnauthorizedError>(responseBody)
                    );
                case 403:
                    throw new ForbiddenError(
                        JsonUtils.Deserialize<HttpForbiddenError>(responseBody)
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
    /// This endpoint serves to complete the MFA (multi-factor authentication)
    /// challenge and return an access and refresh token pair. The complete login
    /// sequence for an MFA-enabled user is as follows:
    ///
    /// 1. The client sends a POST request to `/token` with the `username` and
    /// `password` in the request body.
    /// 2. The API returns a `challenge` in the response body.
    /// 3. The client sends a POST request to `/token/challenge` with the
    /// `challenge` and `code` in the request body.
    /// 4. The API returns an `access_token` and `refresh_token` in the response
    /// body.
    ///
    /// **Access and Refresh tokens should be treated as sensitive data and should
    /// be stored securely.**
    /// </summary>
    /// <example>
    /// <code>
    /// await client.Token.CreateTokenFromChallengeAsync(
    ///     new ChallengeResponseRequest { Challenge = "challenge", Code = "code" }
    /// );
    /// </code>
    /// </example>
    public async Task<TokenResponse> CreateTokenFromChallengeAsync(
        ChallengeResponseRequest request,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Post,
                Path = "token/challenge",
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
                return JsonUtils.Deserialize<TokenResponse>(responseBody)!;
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
                case 401:
                    throw new UnauthorizedError(
                        JsonUtils.Deserialize<HttpUnauthorizedError>(responseBody)
                    );
                case 403:
                    throw new ForbiddenError(
                        JsonUtils.Deserialize<HttpForbiddenError>(responseBody)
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
