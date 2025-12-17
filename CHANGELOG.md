# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-01-16

This release marks the modernization of the fork from the archived [itspriddle/reamaze_api](https://github.com/itspriddle/reamaze_api).

### Changed

- **BREAKING:** Requires Ruby 3.1 or later
- Modernized codebase for Ruby 3.x standards
- Updated Faraday dependency to >= 2.1, < 3
- Uses native Faraday authorization middleware
- Simplified hash transformation utilities
- Improved YARD documentation throughout

### Added

- GitHub Actions CI workflow (replaces Travis CI)
- RuboCop configuration for code style consistency
- `frozen_string_literal` pragma to all Ruby files
- Modern Ruby 3.x syntax (endless methods, shorthand hash syntax)

### Removed

- Travis CI configuration
- Development dependency on `rake-tomdoc`
- Legacy Ruby 2.x compatibility code
- Commented-out/dead code

## [0.8.8] - Previous (archived upstream)

- Final version from original [itspriddle/reamaze_api](https://github.com/itspriddle/reamaze_api)
- Supported Ruby 2.3+
