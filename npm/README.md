# Patent Lookup API

Patent Lookup returns a US patent by number: title, abstract, grant and filing dates, application number, claim count, owner (assignee), primary CPC class and how many later patents cite it. Paid plans add inventors, every CPC classification with its title, the patents it cites and the patents that cite it. Covers 9M+ grants since 1976 (utility, design, plant, reissue), updated weekly from USPTO.

[![npm version](https://img.shields.io/npm/v/@apiverve/patentlookup.svg)](https://www.npmjs.com/package/@apiverve/patentlookup)

This is a JavaScript wrapper for the [Patent Lookup API](https://apiverve.com/marketplace/patentlookup?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/patentlookup
```

Using yarn:
```shell
yarn add @apiverve/patentlookup
```

---

## Configuration

Before using the Patent Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Patent Lookup API documentation is found here: [https://docs.apiverve.com/ref/patentlookup](https://docs.apiverve.com/ref/patentlookup?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const patentlookupAPI = require('@apiverve/patentlookup');
const api = new patentlookupAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  patent: "6285999"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  patent: "6285999"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  patent: "6285999"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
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

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
