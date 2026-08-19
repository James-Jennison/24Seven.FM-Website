# Public Website Contributor Guidance

This repository is limited to public static website source and public assets.

- Do not add PHP, server-side application logic, databases, protected task
  records, tester applications, credentials, access links, or administrator
  workflows.
- Keep the Android Player in `24Seven.FM-Player` and protected onboarding in
  the private `24Seven.FM-Onboarding` repository.
- Validate public-site changes with `./scripts/validate-project-site.sh`.
- Do not deploy, alter DNS/TLS/Cloudflare, or change Webuzo configuration
  without separately scoped owner authorization.
