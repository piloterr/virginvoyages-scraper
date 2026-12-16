<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Virgin Voyages Scraper API by Piloterr – scrape Virgin Voyages data as JSON" width="100%"></a>
</p>

# Virgin Voyages Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Virgin Voyages Scraper API** lets you extract public data from Virgin Voyages as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Virgin Voyages Sailing API** — Fetch one Virgin Voyages itinerary.
- **Virgin Voyages Search API** — Search Virgin Voyages departures on the voyage planner.

Use it for price tracking, review and reputation monitoring, local market research or logistics tracking.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Virgin Voyages Sailing API](#virgin-voyages-sailing-api) | `/v2/virginvoyages/sailing` | 100 | Fetch one Virgin Voyages itinerary. Returns the from-price, the ships, and every departure on that itinerary. Pass currency as USD, GBP, AUD, CAD, EUR, or NZD, or leave it empty for the visitor market. |
| [Virgin Voyages Search API](#virgin-voyages-search-api) | `/v2/virginvoyages/search` | 100 | Search Virgin Voyages departures on the voyage planner. Each page returns 20 sailings, with the ship, dates, departure port, and the per-sailor price. A keyword such as Caribbean filters before paging. Pass currency as USD, GBP, AUD, CAD, EUR, or NZD, or leave it empty for the visitor market. |

## Table of contents

- [How it works](#how-it-works)
- [Virgin Voyages Sailing API](#virgin-voyages-sailing-api)
- [Virgin Voyages Search API](#virgin-voyages-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Virgin Voyages Sailing API

Fetch one Virgin Voyages itinerary. Returns the from-price, the ships, and every departure on that itinerary. Pass currency as USD, GBP, AUD, CAD, EUR, or NZD, or leave it empty for the visitor market.

`GET | POST https://api.piloterr.com/v2/virginvoyages/sailing` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Itinerary URL, pre-checkout URL, package code such as 4NKW, or voyage id. |
| `currency` | string | — | Optional. USD, GBP, AUD, CAD, EUR, or NZD. Empty keeps the visitor market. Use the same value as on search. USD is en_US, GBP is en_GB, AUD is en_AU, CAD is en_CA, EUR is it_IT. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/virginvoyages/sailing",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "4NKW",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VirginVoyagesSailing = {
  url?: string;
  image?: string;
  ports?: {
    day?: number;
    code?: string;
    name?: string;
    country?: string;
  }[];
  price?: number;
  title?: string;
  region?: string;
  currency?: string;
  sailings?: {
    url?: string;
    price?: number;
    title?: string;
    currency?: string;
    end_date?: string;
    best_rate?: boolean;
    price_per?: string;
    ship_name?: string;
    voyage_id?: string;
    cabin_type?: string;
    start_date?: string;
    arrival_port?: string;
    package_code?: string;
    price_display?: string;
    departure_port?: string;
    duration_nights?: number;
    departure_port_code?: string;
  }[];
  price_per?: string;
  ship_name?: string;
  trip_type?: string;
  voyage_id?: unknown;
  cabin_type?: string;
  ship_names?: string[];
  arrival_port?: string;
  package_code?: string;
  price_display?: string;
  departure_port?: string;
  original_price?: number;
  duration_nights?: number;
  arrival_port_code?: string;
  departure_port_code?: string;
  original_price_display?: string;
};

const params = new URLSearchParams({
  "query": "4NKW",
});

const response = await fetch(`https://api.piloterr.com/v2/virginvoyages/sailing?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VirginVoyagesSailing;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/virginvoyages/sailing
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "4NKW"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.virginvoyages.com/book/voyage-planner/fullCruiseDetails?packageCode=4NKW",
  "image": "https://virginvoyages.imgix.net/dam/jcr:551b2f37-0b7e-493c-ac8b-f68d3e548908/IMG-BEACHCLUB-2022-drone-021-extended%201600%C3%97900.png",
  "ports": [
    {
      "day": 1,
      "code": "MIA",
      "name": "Miami, Florida",
      "country": "USA"
    },
    {
      "day": 2,
      "code": "EYW",
      "name": "Key West, Florida",
      "country": "USA"
    }
  ],
  "price": 485,
  "title": "Key West & Bimini Beach Club",
  "region": "Caribbean",
  "currency": "EUR",
  "sailings": [
    {
      "url": "https://www.virginvoyages.com/book/voyage-planner/pre-checkout?packageCode=4NKW&voyageId=BR2612104NKW",
      "price": 787,
      "title": "Key West & Bimini Beach Club",
      "currency": "EUR",
      "end_date": "2026-12-14",
      "best_rate": false,
      "price_per": "sailor",
      "ship_name": "Brilliant Lady",
      "voyage_id": "BR2612104NKW",
      "cabin_type": "Sea Terrace",
      "start_date": "2026-12-10",
      "arrival_port": "Miami, Florida",
      "package_code": "4NKW",
      "price_display": "€787",
      "departure_port": "Miami, Florida",
      "duration_nights": 4,
      "departure_port_code": "MIA"
    },
    {
      "url": "https://www.virginvoyages.com/book/voyage-planner/pre-checkout?packageCode=4NKW&voyageId=RS2804204NKW",
      "price": 485,
      "title": "Key West & Bimini Beach Club",
      "currency": "EUR",
      "end_date": "2028-04-24",
      "best_rate": true,
      "price_per": "sailor",
      "ship_name": "Resilient Lady",
      "voyage_id": "RS2804204NKW",
      "cabin_type": "Insider",
      "start_date": "2028-04-20",
      "arrival_port": "Miami, Florida",
      "package_code": "4NKW",
      "price_display": "€485",
      "departure_port": "Miami, Florida",
      "duration_nights": 4,
      "departure_port_code": "MIA"
    }
  ],
  "price_per": "sailor",
  "ship_name": "Brilliant Lady, Scarlet Lady, Valiant Lady & Resilient Lady",
  "trip_type": "Round trip",
  "voyage_id": null,
  "cabin_type": "Insider",
  "ship_names": [
    "Brilliant Lady",
    "Scarlet Lady"
  ],
  "arrival_port": "Miami, Florida",
  "package_code": "4NKW",
  "price_display": "€485",
  "departure_port": "Miami, Florida",
  "original_price": 677,
  "duration_nights": 4,
  "arrival_port_code": "MIA",
  "departure_port_code": "MIA",
  "original_price_display": "€677"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string |  |
| `image` | string |  |
| `ports[]` | object[] |  |
| `ports[].day` | integer |  |
| `ports[].code` | string |  |
| `ports[].name` | string |  |
| `ports[].country` | string |  |
| `price` | integer |  |
| `title` | string |  |
| `region` | string |  |
| `currency` | string |  |
| `sailings[]` | object[] |  |
| `sailings[].url` | string |  |
| `sailings[].price` | integer |  |
| `sailings[].title` | string |  |
| `sailings[].currency` | string |  |
| `sailings[].end_date` | string |  |
| `sailings[].best_rate` | boolean |  |
| `sailings[].price_per` | string |  |
| `sailings[].ship_name` | string |  |
| `sailings[].voyage_id` | string |  |
| `sailings[].cabin_type` | string |  |
| `sailings[].start_date` | string |  |
| `sailings[].arrival_port` | string |  |
| `sailings[].package_code` | string |  |

## Virgin Voyages Search API

Search Virgin Voyages departures on the voyage planner. Each page returns 20 sailings, with the ship, dates, departure port, and the per-sailor price. A keyword such as Caribbean filters before paging. Pass currency as USD, GBP, AUD, CAD, EUR, or NZD, or leave it empty for the visitor market.

`GET | POST https://api.piloterr.com/v2/virginvoyages/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Optional. Keyword such as Key West or Caribbean, a package code such as 4NKW, or a virginvoyages.com voyage planner URL. Caribbean matches the region even when the title does not say it. An itinerary URL belongs on the s… |
| `page` | number | — | Optional. Page number starting at 1. Each page returns 20 sailings. pagination.next points at the next page, or is null on the last page. |
| `currency` | string | — | Optional. USD, GBP, AUD, CAD, EUR, or NZD. Empty keeps the visitor market. USD is en_US, GBP is en_GB, AUD is en_AU, CAD is en_CA, EUR is it_IT. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/virginvoyages/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Caribbean",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VirginVoyagesSearch = {
  results?: {
    url?: string;
    price?: number;
    title?: string;
    region?: string;
    currency?: string;
    end_date?: string;
    price_per?: string;
    ship_name?: string;
    voyage_id?: string;
    cabin_type?: string;
    start_date?: string;
    arrival_port?: string;
    package_code?: string;
    price_display?: string;
    departure_port?: string;
    duration_nights?: number;
    departure_port_code?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "Caribbean",
});

const response = await fetch(`https://api.piloterr.com/v2/virginvoyages/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VirginVoyagesSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/virginvoyages/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Caribbean"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.virginvoyages.com/book/voyage-planner/pre-checkout?packageCode=4NKW&voyageId=BR2612104NKW",
      "price": 649,
      "title": "Key West & Bimini Beach Club",
      "region": "Caribbean",
      "currency": "GBP",
      "end_date": "2026-12-14",
      "price_per": "sailor",
      "ship_name": "Brilliant Lady",
      "voyage_id": "BR2612104NKW",
      "cabin_type": "Sea Terrace",
      "start_date": "2026-12-10",
      "arrival_port": "Miami, Florida",
      "package_code": "4NKW",
      "price_display": "£649",
      "departure_port": "Miami, Florida",
      "duration_nights": 4,
      "departure_port_code": "MIA"
    }
  ],
  "pagination": {
    "next": "https://www.virginvoyages.com/book/voyage-planner/find-a-voyage?page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 21,
    "total_results": 404
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].region` | string |  |
| `results[].currency` | string |  |
| `results[].end_date` | string |  |
| `results[].price_per` | string |  |
| `results[].ship_name` | string |  |
| `results[].voyage_id` | string |  |
| `results[].cabin_type` | string |  |
| `results[].start_date` | string |  |
| `results[].arrival_port` | string |  |
| `results[].package_code` | string |  |
| `results[].price_display` | string |  |
| `results[].departure_port` | string |  |
| `results[].duration_nights` | integer |  |
| `results[].departure_port_code` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Sailing | Search |
|---|---|---|
| cURL (Bash) | [`sailing`](examples/curl/sailing.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`sailing`](examples/php/sailing.php) | [`search`](examples/php/search.php) |
| C# | [`sailing`](examples/csharp/Sailing.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`sailing`](examples/go/sailing.go) | [`search`](examples/go/search.go) |
| Java | [`sailing`](examples/java/SailingExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`sailing`](examples/ruby/sailing.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`sailing`](examples/nodejs/sailing.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price tracking** — Monitor rates and offers over time.
- **Reputation monitoring** — Track ratings and reviews of venues and competitors.
- **Local market research** — Map businesses, venues and events by area.
- **Logistics visibility** — Follow shipments and statuses where available.
- **Travel products** — Power comparison tools and alerts with structured data.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Virgin Voyages plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.

## FAQ

### Is it legal to scrape Virgin Voyages?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/virginvoyages/sailing` **100**, `/v2/virginvoyages/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Virgin Voyages API return?

Each endpoint returns structured JSON: **Virgin Voyages Sailing** — `url`, `image`, `ports[]`, `ports[].day`, `ports[].code`, `ports[].name`; **Virgin Voyages Search** — `results[]`, `results[].url`, `results[].price`, `results[].title`, `results[].region`, `results[].currency`.

### How do I paginate Virgin Voyages results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [AIDA Cruises Scraper API](https://github.com/piloterr/aida-scraper)
- [Auto Europe Scraper API](https://github.com/piloterr/autoeurope-scraper)
- [Booking Scraper API](https://github.com/piloterr/booking-scraper)
- [Carnival Cruise Line Scraper API](https://github.com/piloterr/carnival-scraper)
- [Celebrity Cruises Scraper API](https://github.com/piloterr/celebritycruises-scraper)
- [Costa Cruises Scraper API](https://github.com/piloterr/costacrociere-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Virgin Voyages is a trademark of its respective owner. This repository is not affiliated with or endorsed by Virgin Voyages. Examples are released under the MIT license.</sub>
