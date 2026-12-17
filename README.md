# Bountysource – Replacement Test Suite

This repository now contains a comprehensive test suite for the core Bountysource application.

## Running the tests locally

```bash
# Ruby tests
bundle install
bundle exec rspec

# JavaScript tests
npm ci
npm test
```

The CI workflow (`.github/workflows/ci.yml`) runs the same commands on every push and pull request.
