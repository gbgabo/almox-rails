# Almox Rails

Rails 8 - Tailwind - Devise - Pagy

## Running

The project requires Ruby 3.3+ installed locally

```bash
bundle install
bin/rails db:prepare   # create database, runs migrations and seeds
bin/dev                # runs Rails server + tailwind watcher together
```

If you prefer to just run `rails server` without watch, generate the CSS once before with:

```bash
bin/rails tailwindcss:build
bin/rails server
```

Access http://localhost:3000 and login with the admin user created through the seed:

```
email: admin@almox.com
password: senha123
```
