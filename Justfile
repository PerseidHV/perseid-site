# The Perseid website: the Zola site, plus one directory of docs for each version under /docs/<version>/.

set shell := ["bash", "-euo", "pipefail", "-c"]

# Each entry is <version>@<git ref>: the docs of that version come from the hypervisor repository at that ref, where
# they live next to the code they describe. The ref is normally the release tag v<version>.
# shortcut: 2027.1.0 is built from main until its tag exists; then make it 2027.1.0@v2027.1.0.
versions := "2027.1.0@main"
hypervisor := "https://forge.oteri.xyz/anthony/hypervisor.git"
project := "perseid"
wrangler := "wrangler@4.177.0"

# List the recipes.
default:
    @just --list

# Build the whole site into dist/ and check its links.
build: clean versions-file site docs redirects check

# Remove the build output.
clean:
    rm -rf build dist

# Write build/versions.json, newest first: Zola reads it for /docs/ and the version picker fetches it.
versions-file:
    mkdir -p build
    printf '%s\n' {{ versions }} | sed 's/@.*//' | sort -rV | sed 's/.*/"&"/' | paste -sd, - | sed 's/.*/[&]/' > build/versions.json

# Build the Zola site into dist/.
site:
    zola build --output-dir dist

# Build every version's docs into dist/docs/.
docs:
    for entry in {{ versions }}; do just version "${entry%@*}" "${entry#*@}"; done
    cp build/versions.json dist/docs/versions.json

# Build one version's guide and API reference into dist/docs/<v>/ from the hypervisor repository at <ref>, with the
# site's look from docs-theme/. Cloning needs FORGE_TOKEN while the repository is private. HYPERVISOR_SRC=<checkout>
# uses a local checkout instead, to preview docs that are not merged yet.
version v ref:
    #!/usr/bin/env bash
    set -euo pipefail
    src="${HYPERVISOR_SRC:-}"
    if [[ -z "${src}" ]]; then
      src="build/src/{{ v }}"
      : "${FORGE_TOKEN:?is not set: it reads the hypervisor repository}"
      # A header from the environment, so the token is in no command line and no .git/config.
      export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=http.extraHeader
      export GIT_CONFIG_VALUE_0="Authorization: token ${FORGE_TOKEN}"
      git clone --quiet --depth 1 --branch "{{ ref }}" --filter=blob:none --sparse {{ hypervisor }} "${src}"
      git -C "${src}" sparse-checkout set docs/user crates/api
    fi
    book="build/book/{{ v }}"
    rm -rf "${book}"
    mkdir -p build/book
    cp -R "${src}/docs/user" "${book}"
    cp docs-theme/perseid.css "${book}/"
    cp docs-theme/perseid-mark.svg "${book}/src/"
    cp -R docs-theme/theme "${book}/"
    MDBOOK_BOOK__TITLE="Perseid HV {{ v }}" MDBOOK_OUTPUT__HTML__ADDITIONAL_CSS='["perseid.css"]' \
      mdbook build "${book}" --dest-dir "${PWD}/dist/docs/{{ v }}/guide"
    mkdir -p "dist/docs/{{ v }}/api"
    cp docs-theme/api/* "${src}/crates/api/openapi.json" "dist/docs/{{ v }}/api/"

# Point /docs/latest/ at the newest version: a rewrite, so the files are not uploaded twice.
redirects:
    newest=$(sed 's/^\["\([^"]*\)".*/\1/' build/versions.json); \
    printf '%s\n' "/docs/latest /docs/$newest/guide/ 302" "/docs/latest/ /docs/$newest/guide/ 302" \
        "/docs/latest/* /docs/$newest/:splat 200" > dist/_redirects

# Fail on a broken link inside the site. Links into /docs/latest/ only resolve on Cloudflare, through _redirects.
check:
    lychee --offline --no-progress --root-dir "$PWD/dist" --exclude '/docs/latest/' 'dist/**/*.html'

# Build, then serve dist/ the way Cloudflare Pages does, _redirects included. `zola serve` is quicker for site pages.
serve: build
    npx --yes {{ wrangler }} pages dev dist

# Upload dist/ to Cloudflare Pages. main is the live site; any other branch is a preview.
deploy branch="main":
    test -f dist/index.html || { echo "dist/ is empty: run just build first" >&2; exit 1; }
    : "${CLOUDFLARE_API_TOKEN:?is not set}" "${CLOUDFLARE_ACCOUNT_ID:?is not set}"
    npx --yes {{ wrangler }} pages deploy dist --project-name {{ project }} --branch "{{ branch }}"
