# ReamazeAPI

[![CI](https://github.com/swupde/reamaze_api/actions/workflows/ci.yml/badge.svg)](https://github.com/swupde/reamaze_api/actions/workflows/ci.yml)

A modern Ruby client for the [Reamaze API](https://www.reamaze.com/api).

> **Note:** This is an actively maintained fork of the archived [itspriddle/reamaze_api](https://github.com/itspriddle/reamaze_api).
> Modernized for Ruby 3.x with updated dependencies and contemporary Ruby patterns.

## Requirements

- Ruby 3.1+

## Installation

Add this line to your application's Gemfile:

```ruby
gem "reamaze_api", github: "swupde/reamaze_api"
```

And then execute:

```sh
bundle install
```

## Usage

### Basic Setup

Initialize a new client instance with your credentials:

```ruby
client = ReamazeAPI.new(
  brand: "brand",          # Your Reamaze subdomain
  login: "me@example.com", # Your Reamaze login
  token: "somehash"        # Your Reamaze API token
)
```

### Global Configuration

If you use a single brand in your application, configure credentials globally:

```ruby
ReamazeAPI.config do |c|
  c.brand = "brand"
  c.login = "me@example.com"
  c.token = "somehash"
end

client = ReamazeAPI.new
```

### Working with Resources

```ruby
# Articles
client.articles.all
client.articles.find("article-slug")
client.articles.create(title: "FAQ", body: "Content...")
client.articles.update("article-slug", title: "Updated FAQ")

# Channels
client.channels.all
client.channels.find("channel-slug")

# Contacts
client.contacts.all
client.contacts.create(email: "user@example.com", name: "User")
client.contacts.update("user@example.com", name: "Updated Name")

# Conversations
client.conversations.all
client.conversations.find("conversation-slug")
client.conversations.create(subject: "Help needed", body: "...")

# Messages
client.messages.all
client.messages.create(conversation_slug: "slug", body: "Reply...")
```

## Pagination

Reamaze paginates responses that return multiple resources. By default you receive page 1:

```ruby
page1 = client.messages.all
page2 = client.messages.all(page: 2)
page3 = client.messages.all(page: 3)
```

### Auto-Pagination

Fetch all results automatically without manually iterating pages:

```ruby
conversations = client.conversations.all(auto_paginate: true)
```

> **Warning:** Be mindful of API rate limiting when auto-paginating large datasets.
> Apply filters where possible: `all(auto_paginate: true, for: "me@example.com")`

If any page returns an error, the error is returned immediately and no further pages are fetched.

## Customization

ReamazeAPI uses [Faraday](https://github.com/lostisland/faraday) for HTTP interactions.
Customize the client by passing a block:

```ruby
client = ReamazeAPI.new do |faraday|
  faraday.headers["User-Agent"] = "My Reamaze Client"
  faraday.response :logger
end
```

## Error Handling

By default, ReamazeAPI returns an error Hash for any API response with status 400-599:

```ruby
client = ReamazeAPI.new(brand: "invalid")
client.articles.all
# => {
#      success: false,
#      payload: {
#        error: "ReamazeAPI::NotFound",
#        message: "GET https://invalid.reamaze.com/api/v1/articles: 404"
#      }
#    }
```

To raise exceptions instead:

```ruby
ReamazeAPI.config do |c|
  c.exceptions = true
end

client.articles.all
# => raises ReamazeAPI::NotFound
```

### Exception Classes

- `ReamazeAPI::Error` - Base error class
- `ReamazeAPI::ClientError` - HTTP 4xx errors
- `ReamazeAPI::Forbidden` - HTTP 403 (authentication failure)
- `ReamazeAPI::NotFound` - HTTP 404 (resource not found)
- `ReamazeAPI::UnprocessableEntity` - HTTP 422 (validation error)
- `ReamazeAPI::TooManyRequests` - HTTP 429 (rate limit exceeded)
- `ReamazeAPI::ServerError` - HTTP 5xx errors

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then run the tests:

```sh
bundle exec rake test
```

Run the linter:

```sh
bundle exec rubocop
```

For an interactive console:

```sh
bin/console
```

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/swupde/reamaze_api.

## Credits

Originally created by [Joshua Priddle](https://github.com/itspriddle). This fork is maintained by [swupde](https://github.com/swupde).

## License

Released under the [MIT License](LICENSE).

Copyright (c) 2016 Joshua Priddle, 2025 swupde
