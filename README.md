# [Patent Lookup API](https://apiverve.com/marketplace/patentlookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Patent Lookup returns a US patent by number: title, abstract, grant and filing dates, application number, claim count, owner (assignee), primary CPC class and how many later patents cite it. Paid plans add inventors, every CPC classification with its title, the patents it cites and the patents that cite it. Covers 9M+ grants since 1976 (utility, design, plant, reissue), updated weekly from USPTO.

The Patent Lookup API provides a simple, reliable way to integrate patent lookup functionality into your applications. Built for developers who need production-ready patent lookup capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/patentlookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/patentlookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/patentlookup)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.PatentLookup)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-patentlookup/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_patentlookup)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/patentlookup)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_patentlookup)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callPatentLookupAPI() {
    try {
        const params = new URLSearchParams({
            patent: '6285999'
        });

        const response = await fetch(`https://api.apiverve.com/v1/patentlookup?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callPatentLookupAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/patentlookup?patent=6285999" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/patentlookup
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/patentlookup) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.PatentLookup
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.PatentLookup) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-patentlookup
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-patentlookup/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_patentlookup
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_patentlookup) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/patentlookup
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/patentlookup) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_patentlookup
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_patentlookup) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:patentlookup-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/patentlookup-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Patent Lookup API](https://apiverve.com/marketplace/patentlookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/patentlookup](https://docs.apiverve.com/ref/patentlookup)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Patent Lookup API is commonly used for:

- **Web Applications** - Add patent lookup features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with patent lookup capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Patent Lookup API:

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

## Support & Community

- 🏠 **API Home**: [Patent Lookup API](https://apiverve.com/marketplace/patentlookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
