# The Perseid website: the Zola site, plus one directory of docs for each version under /docs/<version>/.

set shell := ["bash", "-euo", "pipefail", "-c"]

# shortcut: every version is built from sample/ until a release ships a docs tarball; then unpack those instead.
versions := "2027.0.1 2027.1.0"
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
    printf '%s\n' {{ versions }} | sort -rV | sed 's/.*/"&"/' | paste -sd, - | sed 's/.*/[&]/' > build/versions.json

# Build the Zola site into dist/.
site:
    zola build --output-dir dist

# Build every version's docs into dist/docs/.
docs:
    for v in {{ versions }}; do just version "$v"; done
    cp build/versions.json dist/docs/versions.json

# Build one version's guide and API reference into dist/docs/<v>/, the layout a release's docs tarball will have.
version v:
    MDBOOK_BOOK__TITLE="Perseid {{ v }} (sample)" mdbook build sample/guide --dest-dir "$PWD/dist/docs/{{ v }}/guide"
    mkdir -p "dist/docs/{{ v }}"
    cp -R sample/api "dist/docs/{{ v }}/api"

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
