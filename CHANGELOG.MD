# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Features currently in development.

### Changed
- Ongoing modifications.

### Removed
- Planned removals.

### Fixed
- Bugs currently being addressed.

---

## [1.0.0] - 2025-09-02

### Added
- Initial Rails 7.1 application with PostgreSQL, Redis, and Sidekiq.
- Full Docker setup (`docker-compose`) for web, db, redis, and sidekiq.
- TodoLists and TodoItems scaffold with basic CRUD functionality.
- API endpoints for session management and TodoLists/TodoItems. 
- Frontend integration with Bootstrap 5 and Turbo Streams.
- Proper handling of `tmp` and `log` permissions for Docker and local development.
- Support for running Rails and Sidekiq as the host user inside Docker to avoid `Permission denied`.
- RSpec setup for model, request, and service tests.
- Swagger/OpenAPI documentation structure for API endpoints.

### Changed
- N/A (first stable release)

### Removed
- N/A (first stable release)

### Fixed
- Permissions issues in `tmp/cache` and `log` when switching between Docker and local.

---

## [0.1.0] - 2025-08-30

### Added
- Project cloned from .
- Basic README and `.gitignore`.

### Changed
- N/A

### Removed
- N/A

### Fixed
- N/A