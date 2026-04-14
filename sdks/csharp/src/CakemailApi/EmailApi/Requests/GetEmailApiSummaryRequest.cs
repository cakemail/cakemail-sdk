using CakemailApi.Core;

#nullable enable

namespace CakemailApi;

public record GetEmailApiSummaryRequest
{
    public string? EmailId { get; set; }

    public EmailApiSummaryEngagementEnum? Engagement { get; set; }

    public EmailApiSummaryStatus? Status { get; set; }

    /// <summary>
    /// Convert timestamps to human readable ISO format
    /// </summary>
    public bool? IsoTime { get; set; }

    /// <summary>
    /// Optional Account ID to be used for the request
    /// </summary>
    public int? AccountId { get; set; }

    public int? Page { get; set; }

    public int? PerPage { get; set; }

    /// <summary>
    /// Start time for the report, defaults to 7 days ago.
    /// </summary>
    public int? StartTime { get; set; }

    /// <summary>
    /// End time for the report, defaults to the current time.
    /// </summary>
    public int? EndTime { get; set; }

    /// <summary>
    /// ### Recursive Filter Query Language
    ///
    /// The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
    ///
    /// 1. **`object`**: A nested filter object that defines additional conditions.
    ///
    /// 2. **`string`**: A condition expressed as a single string.
    ///
    /// 3. **`array`**: An array of strings (conditions) or nested filter objects.
    ///
    ///
    /// - The `and` and `or` operators accept `object` and `array`
    ///
    /// - The `not` operator accepts `object` and `string`
    ///
    /// - The `is` operator accepts `object` and `string`
    ///
    /// ### Examples
    ///
    /// #### 1. Simple condition with a string
    ///
    /// ```json
    /// { "is": "condition1" }
    ///  ```
    ///
    ///  #### 2. Array of strings
    ///
    /// ```json
    /// { "or": ["condition1", "condition2"] }
    /// ```
    ///
    /// #### 3. Nested filter object
    ///
    /// ```json
    /// { "not": { "and": ["condition1", "condition2"] } }
    /// ```
    ///
    /// #### 4. Complex recursive query
    ///
    /// ```json
    /// { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
    /// ```
    ///
    /// </summary>
    public string? Tags { get; set; }

    /// <summary>
    /// ### Recursive Filter Query Language
    ///
    /// The filter is a JSON object that represents a recursive query structure. It uses the logical operators `and`, `or`, `not` and `is` as keys, with the following types of values:
    ///
    /// 1. **`object`**: A nested filter object that defines additional conditions.
    ///
    /// 2. **`string`**: A condition expressed as a single string.
    ///
    /// 3. **`array`**: An array of strings (conditions) or nested filter objects.
    ///
    ///
    /// - The `and` and `or` operators accept `object` and `array`
    ///
    /// - The `not` operator accepts `object` and `string`
    ///
    /// - The `is` operator accepts `object` and `string`
    ///
    /// ### Examples
    ///
    /// #### 1. Simple condition with a string
    ///
    /// ```json
    /// { "is": "condition1" }
    ///  ```
    ///
    ///  #### 2. Array of strings
    ///
    /// ```json
    /// { "or": ["condition1", "condition2"] }
    /// ```
    ///
    /// #### 3. Nested filter object
    ///
    /// ```json
    /// { "not": { "and": ["condition1", "condition2"] } }
    /// ```
    ///
    /// #### 4. Complex recursive query
    ///
    /// ```json
    /// { "and": [ { "or": ["condition1", "condition2"] }, { "not": { "and": ["condition3", "condition4"] } } ] }
    /// ```
    ///
    /// </summary>
    public string? Providers { get; set; }

    /// <summary>
    /// Sort term and direction, using syntax `[-|+]term`.
    ///
    /// Valid terms:
    ///   - `submitted_time`
    /// </summary>
    public string? Sort { get; set; }

    /// <summary>
    /// Email address to filter by, with optional operator.
    ///
    /// #### Operators:
    /// ==: Exact match (default)
    /// !=: Not equal
    /// ~~: Like (anywhere in the email)
    /// !~: Not like (anywhere in the email)
    /// </summary>
    public string? Email { get; set; }

    public override string ToString()
    {
        return JsonUtils.Serialize(this);
    }
}
