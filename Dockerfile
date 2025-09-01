# Use Ruby 3.1 official image
FROM ruby:3.1-slim

# Install system dependencies
RUN apt-get update -qq && \
    apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    npm \
    git \
    curl && \
    rm -rf /var/lib/apt/lists/*

# Create user to avoid permission issues
RUN groupadd -r rails && useradd -r -g rails -m rails

# Set working directory
WORKDIR /app

# Change ownership of app directory
RUN chown -R rails:rails /app

# Switch to rails user
USER rails

# Copy Gemfile and Gemfile.lock
COPY --chown=rails:rails Gemfile Gemfile.lock ./

# Install gems
RUN bundle install

# Copy the rest of the application
COPY --chown=rails:rails . .

# Create necessary directories with correct permissions
RUN mkdir -p tmp/pids tmp/cache log && \
    chmod -R 755 tmp log

# Precompile assets (if needed)
RUN bundle exec rails assets:precompile RAILS_ENV=production || true

# Expose port
EXPOSE 3000

# Default command
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
