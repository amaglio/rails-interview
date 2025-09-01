# rails-interview / TodoApi (Fork - Development Guide)

This is a fork of the Todo List API built in Ruby on Rails 7. This version includes additional development instructions for running Redis, Sidekiq, and Puma via `bin/dev`.

---

## Requirements

* Ruby 3.x
* Rails 7.x
* PostgreSQL
* Redis
* Node.js & Yarn

> `bin/dev` will automatically handle Redis, Sidekiq, and Puma.

---

## Setup

Install dependencies, setup database, and seed data:

```bash
bin/setup
```

This will:

* Install Ruby gems
* Install JS dependencies
* Setup database (`rails db:setup`)
* Load initial seeds

---

## Running the App

Start all services with a single command:

```bash
bin/dev
```

This will:

* Start Redis (if not already running)
* Start Sidekiq (logs in `log/sidekiq.log`)
* Start Puma

> `bin/dev` ensures proper shutdown of Sidekiq and Redis if they were started by the script.

---

## Running Tests

Run all tests:

```bash
bin/rspec
```

Integration tests: [https://github.com/crunchloop/interview-tests](https://github.com/crunchloop/interview-tests)

---

## API Documentation

* OpenAPI spec: `config/swagger/swagger.yml`
* Swagger UI: [http://localhost:3000/api-docs/](http://localhost:3000/api-docs/)

---

## Important Endpoints

| Endpoint                                                             | Description                                       |
| -------------------------------------------------------------------- | ------------------------------------------------- |
| [`http://localhost:3000/health`](http://localhost:3000/health)       | Health check of the API, returns server status.   |
| [`http://localhost:3000/api-docs/`](http://localhost:3000/api-docs/) | Swagger UI for interactive API exploration.       |
| [`http://localhost:3000/sidekiq`](http://localhost:3000/sidekiq)     | Sidekiq Web UI to view jobs, history, and status. |

> All endpoints run on `http://localhost:3000` by default.

---

## Contact

* Ing. Adrian Matias Magliola, adrian.magliola@gmail.com
