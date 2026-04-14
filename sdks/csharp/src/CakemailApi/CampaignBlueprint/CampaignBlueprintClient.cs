using System.Net.Http;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;
using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public partial class CampaignBlueprintClient
{
    private RawClient _client;

    internal CampaignBlueprintClient(RawClient client)
    {
        _client = client;
    }

    /// <summary>
    /// List all available campaign blueprints. Blueprints are pre-built
    /// campaign designs that can be used as starting points.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.CampaignBlueprint.ListCampaignBlueprintsAsync(new ListCampaignBlueprintsRequest());
    /// </code>
    /// </example>
    public async Task<CampaignBlueprintsResponse> ListCampaignBlueprintsAsync(
        ListCampaignBlueprintsRequest request,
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
        if (request.Filter != null)
        {
            _query["filter"] = request.Filter;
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
                Path = "campaign-blueprints",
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
                return JsonUtils.Deserialize<CampaignBlueprintsResponse>(responseBody)!;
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
    /// Retrieve the full details of a campaign blueprint, including its
    /// content and metadata.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.CampaignBlueprint.GetCampaignBlueprintAsync(1, new GetCampaignBlueprintRequest());
    /// </code>
    /// </example>
    public async Task<CampaignBlueprintResponse> GetCampaignBlueprintAsync(
        int blueprintId,
        GetCampaignBlueprintRequest request,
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
                Path = $"campaign-blueprints/{blueprintId}",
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
                return JsonUtils.Deserialize<CampaignBlueprintResponse>(responseBody)!;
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
    /// Render a campaign blueprint's HTML content for preview.
    /// </summary>
    /// <example>
    /// <code>
    /// await client.CampaignBlueprint.RenderCampaignBlueprintAsync(1);
    /// </code>
    /// </example>
    public async Task RenderCampaignBlueprintAsync(
        int blueprintId,
        RequestOptions? options = null,
        CancellationToken cancellationToken = default
    )
    {
        var response = await _client.MakeRequestAsync(
            new RawClient.JsonApiRequest
            {
                BaseUrl = _client.Options.BaseUrl,
                Method = HttpMethod.Get,
                Path = $"campaign-blueprints/{blueprintId}/render",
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
}
