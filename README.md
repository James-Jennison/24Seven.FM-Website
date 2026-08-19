# 24Seven.FM Website

The public website for the 24Seven.FM Player project. It contains only static,
public product, engineering, quality, roadmap, resource, and privacy content.

## Repository boundaries

- `James-Jennison/24Seven.FM-Player` contains the native Android Player.
- `James-Jennison/24Seven.FM-Onboarding` is private and contains the protected
  tester/coordinator portal.
- This repository must not contain portal PHP, tester records, task
  assignments, protected configuration, access credentials, or authentication
  routes.

See [repository ownership](docs/REPOSITORY_OWNERSHIP.md) for the exact split
and the composed-release boundary.

## Local validation

Run:

```bash
./scripts/validate-project-site.sh
```

The validator prepares the generated privacy page and artwork, builds the
static artifact, and checks routes, metadata, links, and public-content
boundaries. It does not deploy the website.

## Deployment boundary

This repository preserves the existing public website, including the Tester
Hub markup and browser-side behavior. Its protected same-origin portal routes
are supplied by the private onboarding runtime under
`deploy/composition-contract.json`; a static-only artifact must never replace
that composed release. It owns the Product at `player.jamesjennison.net`, not
the independently served Product Development Workspace at
`dev.jamesjennison.net`; that live surface is protected by
`deploy/site-ownership.json`. Webuzo, Cloudflare, DNS, TLS, staging, and
production cutovers remain separate owner-authorized work.
