# Public website content synchronization

The public website intentionally has no runtime dependency on the native
Player or protected onboarding repositories. This prevents a public-site
deployment from carrying portal code or tester data.

When a Player release changes public claims, screenshots, release status, or
privacy language:

1. update the authoritative Player release material;
2. copy only reviewed, public-safe text or assets into this repository;
3. update `site/_data/project.yml` and the affected pages;
4. run `./scripts/validate-project-site.sh`; and
5. use a separately approved static-site deployment/cutover.

Never copy application forms, mail content, tester task assignments,
administrator workflows, runtime configuration, or any protected database
material into this repository.
