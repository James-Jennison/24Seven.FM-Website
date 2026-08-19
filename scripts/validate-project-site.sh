#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repository_root="$(cd -- "${script_dir}/.." && pwd)"

if git -C "${repository_root}" ls-files \
  'site/*.php' \
  'site/**.php' \
  'site/onboarding-workspace/**' \
  'site/_data/tester_tasks.json' \
  'site/assets/onboarding-*.css' \
  'site/assets/onboarding-*.js' \
  'site/assets/private-tester-queue.js' | grep -q .; then
  printf '%s\n' 'Public website source contains a protected onboarding runtime path.' >&2
  exit 1
fi

"${script_dir}/build-project-site.sh"
node --check "${repository_root}/site/assets/project.js"
node --check "${repository_root}/site/assets/theme-init.js"
python3 "${script_dir}/validate-project-site.py" "${repository_root}/_site"
