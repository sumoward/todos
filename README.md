# Todos

Upcase Rails and RSpec tutorial: https://thoughtbot.com/upcase/test-driven-rails

## Requirements

- Ruby 4.0.10 (see `.ruby-version`)
- Rails 8.1.4.1
- SQLite 3

## Setup

```sh
bundle install
bin/rails db:prepare
```

## Running

```sh
bin/rails server
```

## Tests

```sh
bundle exec rspec
```

If your shell exports a `DATABASE_URL`, unset it first; Rails gives it precedence over `config/database.yml`.

## Configuration

- `SECRET_KEY_BASE`: required in production. Development and test generate a local key in `tmp/local_secret.txt`.
