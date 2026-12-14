# AI Lessons Learned — Todos

This page captures what I learned while building, modernizing, and testing **todos** with AI coding tools.

## Key Takeaways

- Using AI to audit account and todo edge cases caught real gaps like whitespace-only passwords and toggling completion on restored legacy todos.
- A layered RSpec suite (model, request, and feature specs) made AI-assisted refactoring fast and verifiable.
- Keeping SQLite as the default store keeps local runs and CI fast with zero external services.

## Workflow Notes

- I keep verification automated (unit tests, linters, or offline checks) so AI-assisted changes are validated objectively rather than by eye.
- I review security-sensitive paths—credentials, proxy headers, serialization, and file I/O—explicitly before publishing a repository.
