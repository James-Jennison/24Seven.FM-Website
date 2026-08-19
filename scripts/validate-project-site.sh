#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repository_root="$(cd -- "${script_dir}/.." && pwd)"

"${script_dir}/build-project-site.sh"
node --check "${repository_root}/site/assets/project.js"
node --check "${repository_root}/site/assets/theme-init.js"
python3 "${script_dir}/validate-project-site.py" "${repository_root}/_site"
