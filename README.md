# Todos

A small Rails and SQLite app for private todo lists. Create an account, add a
todo, and mark it complete or reopen it. The app started as an exercise from
[Thoughtbot's Test-Driven Rails course](https://thoughtbot.com/upcase/test-driven-rails).

## Run locally

Install the Ruby version in `.ruby-version` and the Bundler version under
`BUNDLED WITH` in `Gemfile.lock`. If Bundler must build native gems from source,
you may also need a compiler and SQLite development headers.

```sh
bin/setup --skip-server
bin/rails server
```

Open <http://localhost:3000> and choose **Create an account**. No external
database, JavaScript runtime, or email service is required.

## Check changes

```sh
RAILS_ENV=test bin/rails db:prepare
bundle exec rspec
bundle exec rubocop
bundle exec brakeman --no-pager
bundle exec bundler-audit check --update
```

CI runs these checks and verifies that production assets compile.

If your shell exports `DATABASE_URL`, unset it before running local checks;
it overrides `config/database.yml`.

## Upgrade from the email-only version

Back up your SQLite database, then run `bin/rails db:migrate` in the same
environment that uses it (set `RAILS_ENV=production` for a production database).
The migration preserves old todos, including their email and completion state.
It deliberately does not link them to new accounts: the old sign-in flow did
not verify identity, so knowledge of a matching email cannot grant access to
historical data. If legacy data needs to be restored, an operator must verify
ownership independently before assigning the rows to the correct account.
Old sign-in cookies are no longer accepted.

## Production and limitations

Set a private `SECRET_KEY_BASE` (generate it with `bin/rails secret`), prepare the
database with `RAILS_ENV=production bin/rails db:prepare`, and precompile assets
with `RAILS_ENV=production bin/rails assets:precompile`. Use a new secret if a
previous deployment reused a key from the old tutorial. Run the app behind
HTTPS, and back up the SQLite database on persistent disk.

This is a tutorial app, not a hosted account service. Email addresses are login
identifiers, not verified identities. There is no password recovery. Sign-in
and registration are rate-limited per IP in the process's cache; use a shared
cache and appropriate proxy settings before running multiple processes or
exposing the app broadly.

## Documentation

- [Wiki seed pages](wiki/Home.md) in this repository (to be published to the GitHub wiki)
- [Contributing](CONTRIBUTING.md)
- [Security policy](SECURITY.md)
- [Code of conduct](CODE_OF_CONDUCT.md)

## Licence

MIT — see [LICENSE](LICENSE).
