# Public website content synchronization

The public website intentionally contains no protected runtime or tester data.
It does preserve the current public website experience, including its
tester-intake entry page and client-side behavior. The protected handler is
owned by the private onboarding deployment contract, not this repository.

When a Player release changes public claims, screenshots, release status, or
privacy language:

1. update the authoritative Player release material;
2. copy only reviewed, public-safe text or assets into this repository;
3. update `site/_data/project.yml` and the affected pages;
4. run `./scripts/validate-project-site.sh`; and
5. use a separately approved static-site deployment/cutover.

Never copy mail content, tester task assignments, administrator workflows,
runtime configuration, or any protected database material into this
repository. Do not remove or redesign public pages as part of a repository
split. The existing same-origin portal paths remain a composed-release
dependency recorded in `deploy/composition-contract.json`; they are not a
reason to change public links, forms, or client behavior. Any future handler-
origin change must be an explicit, tested website and onboarding cutover
change.
