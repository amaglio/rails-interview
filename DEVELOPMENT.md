This is a fork of the Todo List API built in Ruby on Rails 7. This version includes additional development instructions for running Redis, Sidekiq, and Puma via `bin/dev`, as well as an optional Docker setup.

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

## Running Rubocop

Run linter:

```bash
bin/rubocop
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

## Docker Setup (Alternative)

For a containerized development environment with all services:

### Prerequisites

* Docker
* Docker Compose

### Build and Run

Start all services (Rails, PostgreSQL, Redis, Sidekiq) with Docker:

```bash
# Build and start all containers
docker-compose up --build --no-cache      

# Or run in background
docker-compose up --build -d
```

### Initial Database Setup

```bash

# Crear y migrar development
docker-compose exec web rails db:create db:migrate db:seed

# Crear y migrar test
docker-compose exec web RAILS_ENV=test rails db:create db:migrate
```

### Useful Docker Commands

```bash
# View logs
docker-compose logs -f

# View specific service logs
docker-compose logs -f web
docker-compose logs -f sidekiq

# Stop all services
docker-compose down

# Rebuild after code changes
docker-compose up --build

# Run Rails console
docker-compose exec web rails console

# Run tests
docker-compose exec web bin/rspec
```

### Docker Services

| Service | Port | Description              |
| ------- | ---- | ------------------------ |
| web     | 3000 | Rails application (Puma) |
| db      | 5432 | PostgreSQL database      |
| redis   | 6379 | Redis server             |
| sidekiq | -    | Background job processor |

Docker setup provides an isolated environment and eliminates local dependency management.

---

## Contact

* Adrian Magliola / adrian.magliola@gmail.com
