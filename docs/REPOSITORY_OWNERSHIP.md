# Repository ownership

This repository is the source of truth for the public 24Seven.FM website:
pages, assets, release language, and browser-side Tester Hub behavior.

The native Android application belongs in `James-Jennison/24Seven.FM-Player`.
The protected PHP onboarding runtime belongs in private
`James-Jennison/24Seven.FM-Onboarding`.

The public Tester Hub deliberately keeps its current same-origin links and
form behavior. The matching protected handlers are supplied only when this
website artifact is composed with the private Onboarding runtime using the
published composition contracts. This repository cannot be promoted as a
standalone replacement for that combined release.

No source change here deploys a site. Staging and production cutovers require
separate approval, immutable source revisions, a validated composed artifact,
and a retained rollback artifact.
