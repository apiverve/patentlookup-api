Patent Lookup API
============

Patent Lookup returns a US patent by number: title, abstract, grant and filing dates, application number, claim count, owner (assignee), primary CPC class and how many later patents cite it. Paid plans add inventors, every CPC classification with its title, the patents it cites and the patents that cite it. Covers 9M+ grants since 1976 (utility, design, plant, reissue), updated weekly from USPTO.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.PatentLookup.svg)](https://www.nuget.org/packages/APIVerve.API.PatentLookup)

This is a .NET wrapper for the [Patent Lookup API](https://apiverve.com/marketplace/patentlookup?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.PatentLookup
```

Using the Package Manager:
```
nuget install APIVerve.API.PatentLookup
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.PatentLookup
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.PatentLookup"
5. Click on the APIVerve.API.PatentLookup package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Patent Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.PatentLookup;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentLookupQueryOptions {
            Patent = "6285999"
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The Patent Lookup API documentation is found here: [https://docs.apiverve.com/ref/patentlookup](https://docs.apiverve.com/ref/patentlookup?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Patent Lookup API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PatentLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentLookupQueryOptions {
            Patent = "6285999"
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.PatentLookup;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentLookupQueryOptions {
            Patent = "6285999"
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PatentLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentLookupQueryOptions {
            Patent = "6285999"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PatentLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new PatentLookupQueryOptions {
            Patent = "6285999"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new PatentLookupQueryOptions {
    Patent = "6285999"
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new PatentLookupQueryOptions {
    Patent = "6285999"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new PatentLookupQueryOptions {
    Patent = "6285999"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new PatentLookupQueryOptions {
    Patent = "6285999"
};

using (var apiClient = new PatentLookupAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
```

---

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "patentNumber": "6285999",
    "type": "utility",
    "kind": "A",
    "title": "Method for node ranking in a linked database",
    "abstract": "A method assigns importance ranks to nodes in a linked database, such as any database of documents containing citations, the world wide web or any other hypermedia database. The rank assigned to a document is calculated from the ranks of documents citing it. In addition, the rank of a document is calculated from a constant representing the probability that a browser through the database will randomly jump to the document. The method is particularly useful in enhancing the performance of search engine results for hypermedia databases, such as the world wide web, whose documents have a large variation in quality.",
    "grantDate": "2001-09-04",
    "filingDate": "1998-01-09",
    "applicationNumber": "09004827",
    "claimsCount": 29,
    "assignees": [
      {
        "name": "The Board of Trustees of the Leland Stanford Junior University",
        "country": "US",
        "type": "company"
      }
    ],
    "inventors": [
      {
        "name": "Lawrence Page",
        "city": "Stanford",
        "state": "CA",
        "country": "US"
      }
    ],
    "primaryCpc": "G06F16/951",
    "classifications": [
      {
        "code": "G06F16/951",
        "title": "Information retrieval; Database structures therefor; File system structures therefor-Details of database functions independent of the retrieved data types-Retrieval from the web-Indexing; Web crawling techniques"
      },
      {
        "code": "G06F16/382",
        "title": "Information retrieval; Database structures therefor; File system structures therefor-of unstructured textual data -Retrieval characterised by using metadata, e.g. metadata not derived from the content or metadata generated manually-using citations"
      },
      {
        "code": "Y10S707/99935",
        "title": "Data processing: database and file management or data structures-Database or file accessing-Query processing, i.e. searching-Query augmenting and refining, e.g. inexact access"
      },
      {
        "code": "Y10S707/99937",
        "title": "Data processing: database and file management or data structures-Database or file accessing-Sorting"
      }
    ],
    "citedPatentsCount": 7,
    "citedPatents": [
      {
        "patentNumber": "4953106",
        "date": "1990-08-01",
        "citedBy": null
      },
      {
        "patentNumber": "5450535",
        "date": "1995-09-01",
        "citedBy": null
      },
      {
        "patentNumber": "5748954",
        "date": "1998-05-01",
        "citedBy": null
      },
      {
        "patentNumber": "5752241",
        "date": "1998-05-01",
        "citedBy": null
      },
      {
        "patentNumber": "5832494",
        "date": "1998-11-01",
        "citedBy": null
      }
    ],
    "citedByCount": 1129,
    "citedBy": [
      {
        "patentNumber": "12805462",
        "grantDate": "2026-11-24"
      },
      {
        "patentNumber": "12783591",
        "grantDate": "2026-11-03"
      },
      {
        "patentNumber": "12783618",
        "grantDate": "2026-11-03"
      },
      {
        "patentNumber": "12775651",
        "grantDate": "2026-10-27"
      },
      {
        "patentNumber": "12775906",
        "grantDate": "2026-10-27"
      }
    ],
    "source": "USPTO",
    "dataAsOf": {
      "patents": "2026-11-24",
      "maintenanceFees": "2026-11-23"
    }
  }
}
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
