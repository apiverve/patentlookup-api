# Patent Lookup API - Ruby Gem

Patent Lookup returns a US patent by number: title, abstract, grant and filing dates, application number, claim count, owner (assignee), primary CPC class and how many later patents cite it. Paid plans add inventors, every CPC classification with its title, the patents it cites and the patents that cite it. Covers 9M+ grants since 1976 (utility, design, plant, reissue), updated weekly from USPTO.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_patentlookup'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_patentlookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_patentlookup'

# Initialize the client
client = APIVerve::Patentlookup::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({ patent: "6285999" })

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ patent: "6285999" })
  puts response["data"]
rescue APIVerve::Patentlookup::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Patentlookup::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Patentlookup::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/patentlookup?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/patentlookup?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/patentlookup?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
