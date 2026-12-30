<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=dekudeals-scraper"><img src="images/banner.png" alt="Deku Deals Scraper API by Piloterr – scrape Deku Deals data as JSON" width="100%"></a>
</p>

# Deku Deals Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=dekudeals-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Deku Deals Scraper API** lets you extract public data from Deku Deals as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Deku Deals Product API** — Get one game from Deku Deals by URL or slug: current price, list price, discount, store offers, release date, publisher and ratings.
- **Deku Deals Search API** — Search Deku Deals by keyword or search URL and get game titles, current and original prices, discounts and links, page by page.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Deku Deals Product API](#deku-deals-product-api) | `/v2/dekudeals/product` | 200 | Get one game from Deku Deals by URL or slug |
| [Deku Deals Search API](#deku-deals-search-api) | `/v2/dekudeals/search` | 200 | Search Deku Deals by keyword or search URL and get game titles, current and original prices, discounts and links, page by page. |

## Table of contents

- [How it works](#how-it-works)
- [Deku Deals Product API](#deku-deals-product-api)
- [Deku Deals Search API](#deku-deals-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=dekudeals-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Deku Deals Product API

Get one game from Deku Deals by URL or slug: current price, list price, discount, store offers, release date, publisher and ratings.

`GET | POST https://api.piloterr.com/v2/dekudeals/product` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Deku Deals item URL or slug. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/dekudeals/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.dekudeals.com/items/the-legend-of-zelda-links-awakening",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DekuDealsProduct = {
  id?: string;
  url?: string;
  msrp?: number;
  pegi?: number;
  image?: string;
  price?: number;
  title?: string;
  genres?: string[];
  offers?: {
    url?: string;
    price?: number;
    store?: string;
    edition?: string;
    discount?: string;
    platform?: string;
    price_display?: string;
  }[];
  players?: string;
  currency?: string;
  discount?: string;
  developer?: string;
  languages?: string[];
  platforms?: string[];
  publisher?: string;
  metacritic?: number;
  play_modes?: string[];
  description?: unknown;
  msrp_display?: string;
  release_date?: string;
  download_size?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.dekudeals.com/items/the-legend-of-zelda-links-awakening",
});

const response = await fetch(`https://api.piloterr.com/v2/dekudeals/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DekuDealsProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/dekudeals/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.dekudeals.com/items/the-legend-of-zelda-links-awakening"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "hollow-knight",
  "url": "https://www.dekudeals.com/items/hollow-knight",
  "msrp": 14.99,
  "pegi": 7,
  "image": "https://cdn.dekudeals.com/images/7bf6d8d16a502f7b78bc85554d1c302b1adafdae/w540.jpg",
  "price": 7.49,
  "title": "Hollow Knight",
  "genres": [
    "Action"
  ],
  "offers": [
    {
      "url": "https://www.nintendo.com/fr-fr/Games/Nintendo-Switch-games/Game-3016593.html?nsuid=70010000118322",
      "price": 7.49,
      "store": "Nintendo eShop",
      "edition": "Switch 2 Digital",
      "discount": "-50%",
      "platform": "Switch 2",
      "price_display": "€7,49"
    },
    {
      "url": "https://www.nintendo.com/fr-fr/Games/Nintendo-Switch-games/Game-1125772.html?nsuid=70010000003207",
      "price": 7.49,
      "store": "Nintendo eShop",
      "edition": "Switch Digital",
      "discount": "-50%",
      "platform": "Switch",
      "price_display": "€7,49"
    }
  ],
  "players": "Offline: 1",
  "currency": "EUR",
  "discount": "-50%",
  "developer": "Team Cherry",
  "languages": [
    "Japanese",
    "Portuguese"
  ],
  "platforms": [
    "Nintendo Switch 2",
    "Nintendo Switch"
  ],
  "publisher": "Team Cherry",
  "metacritic": 90,
  "play_modes": [
    "TV",
    "Tabletop"
  ],
  "description": null,
  "msrp_display": "€14,99",
  "release_date": "2018-06-13",
  "download_size": "1.463 GB",
  "price_display": "€7,49"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Item slug from the URL. |
| `url` | string | URL of the item page. |
| `msrp` | number | Recommended retail price. |
| `pegi` | integer | PEGI age rating. |
| `image` | string | URL of the cover picture. |
| `price` | number | Price of the first offer of the price table. |
| `title` | string | Name of the game. |
| `genres` | string[] | Genres of the game. |
| `offers[]` | object[] | Store offers with store, edition, platform, price, price_display, url and, when shown, discount. |
| `offers[].url` | string |  |
| `offers[].price` | number |  |
| `offers[].store` | string |  |
| `offers[].edition` | string |  |
| `offers[].discount` | string |  |
| `offers[].platform` | string |  |
| `offers[].price_display` | string |  |
| `players` | string | Number of players as written on the page. |
| `currency` | string | Currency code of the prices, EUR, GBP or USD. |
| `discount` | string | Discount of the first offer, or null. |
| `developer` | string | Developer of the game. |
| `languages` | string[] | Supported languages. |
| `platforms` | string[] | Platforms of the game, one name per entry. |
| `publisher` | string | Publisher of the game. |
| `metacritic` | integer | Metacritic score. |
| `play_modes` | string[] | Play modes, such as TV or Handheld. |

## Deku Deals Search API

Search Deku Deals by keyword or search URL and get game titles, current and original prices, discounts and links, page by page.

`GET | POST https://api.piloterr.com/v2/dekudeals/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Deku Deals search URL. |
| `page` | number | — | Page number, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/dekudeals/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "zelda",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DekuDealsSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    currency?: string;
    discount?: string;
    price_display?: string;
    original_price?: number;
    original_price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "zelda",
});

const response = await fetch(`https://api.piloterr.com/v2/dekudeals/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DekuDealsSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/dekudeals/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "zelda"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "metroid-prime-4-beyond",
      "url": "https://www.dekudeals.com/items/metroid-prime-4-beyond",
      "image": "https://cdn.dekudeals.com/images/608e690fcb9a889cb403069cda7946b1058deae0/w540.jpg",
      "price": 41.97,
      "title": "Metroid Prime 4: Beyond",
      "currency": "EUR",
      "discount": "-30%",
      "price_display": "€41,97",
      "original_price": 59.99,
      "original_price_display": "€59,99"
    },
    {
      "id": "metroid-dread",
      "url": "https://www.dekudeals.com/items/metroid-dread",
      "image": "https://cdn.dekudeals.com/images/0dc998e40430789e48c074728cc7a908680f52b8/w540.jpg",
      "price": 59.99,
      "title": "Metroid Dread",
      "currency": "EUR",
      "discount": null,
      "price_display": "€59,99",
      "original_price": null,
      "original_price_display": null
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 22,
    "total_pages": 1,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Games of this page with id, title, url, image, currency, price, price_display, original_price, original_price_display and discount. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].currency` | string |  |
| `results[].discount` | string |  |
| `results[].price_display` | string |  |
| `results[].original_price` | number |  |
| `results[].original_price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the next page or null. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Deku Deals plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=dekudeals-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Deku Deals?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/dekudeals/product` **200**, `/v2/dekudeals/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=dekudeals-scraper) for plans.

### What data does the Deku Deals API return?

Each endpoint returns structured JSON: **Deku Deals Product** — `id`, `url`, `msrp`, `pegi`, `image`, `price`; **Deku Deals Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### How do I paginate Deku Deals results?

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=dekudeals-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=dekudeals-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=dekudeals-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=dekudeals-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Deku Deals is a trademark of its respective owner. This repository is not affiliated with or endorsed by Deku Deals. Examples are released under the MIT license.</sub>
