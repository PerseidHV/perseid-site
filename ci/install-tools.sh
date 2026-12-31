#!/usr/bin/env bash
#
# Installs the pinned build tools for CI (Linux x86_64) into ~/.local/bin, checking each download's SHA-256.
# Locally, install the same tools with a package manager (brew install zola mdbook lychee just).

set -euo pipefail

readonly BIN_DIR="${HOME}/.local/bin"

# Each line: tool name, SHA-256 of the archive, archive URL.
readonly TOOLS="
zola 7d77a4220a4f699cba2fc0e0c7859f780e887e269159ad4fab90e11ea16c906f https://github.com/getzola/zola/releases/download/v0.23.6/zola-v0.23.6-x86_64-unknown-linux-musl.tar.gz
mdbook 5222beabd3e37dc5be0d18ff99b79058469354db5c220153a1b92db5ba12be89 https://github.com/rust-lang/mdBook/releases/download/v0.5.4/mdbook-v0.5.4-x86_64-unknown-linux-musl.tar.gz
lychee 740b9737c542a8fb3f78e1c56542b72963b510c7183c2af15730d6f050d6481f https://github.com/lycheeverse/lychee/releases/download/lychee-v0.25.0/lychee-x86_64-unknown-linux-gnu.tar.gz
just c8f0c3c43a4ad4061857a491dce23427f2828f24cff2ebb6dd8d8024ba79a131 https://github.com/casey/just/releases/download/1.60.0/just-1.60.0-x86_64-unknown-linux-musl.tar.gz
"

#######################################
# Downloads one archive, checks its hash and puts the named binary in BIN_DIR.
# Arguments:
#   Tool name, expected SHA-256, archive URL.
#######################################
install_tool() {
  local name="$1" sha="$2" url="$3"
  local work
  work="$(mktemp -d)"
  curl -sSLf --retry 3 -o "${work}/archive.tar.gz" "${url}"
  echo "${sha}  ${work}/archive.tar.gz" | sha256sum --check --quiet
  tar -xzf "${work}/archive.tar.gz" -C "${work}"
  # The binary sits at the top of some archives and in a folder in others.
  install -m 0755 "$(find "${work}" -type f -name "${name}" | head -n 1)" "${BIN_DIR}/${name}"
  rm -rf "${work}"
}

main() {
  mkdir -p "${BIN_DIR}"
  local name sha url
  while read -r name sha url; do
    [[ -n "${name}" ]] || continue
    install_tool "${name}" "${sha}" "${url}"
  done <<< "${TOOLS}"
  if [[ -n "${GITHUB_PATH:-}" ]]; then
    echo "${BIN_DIR}" >> "${GITHUB_PATH}"
  fi
}

main "$@"
