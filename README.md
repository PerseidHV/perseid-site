# perseid-site

The Perseid HV website, <https://perseidhv.org>, served by Cloudflare Pages:
the product pages, the blog, the release notes, and the user guide and API
reference of every release.

## Layout

Path                     | What                              | Source
------------------------ | --------------------------------- | ---------------------
`/`, `/download/`, ...   | Product pages                     | `content/`, built by Zola
`/blog/`                 | Blog                              | `content/blog/`
`/releases/<version>/`   | Release notes, one page a release | `content/releases/`
`/docs/`                 | Every version of the docs         | `templates/docs.html`
`/docs/<version>/guide/` | User guide                        | mdBook
`/docs/<version>/api/`   | API reference from OpenAPI        | Redoc
`/docs/latest/...`       | The newest version                | `_redirects` rewrite

The guide and the API reference live in the hypervisor repository, next to the
code they describe: the guide is the mdBook in `docs/user/`, the reference is
`crates/api/openapi.json`. For each version, `just version` clones that
repository at the version's git ref (normally its release tag) and builds both
with the site's look from `docs-theme/`. The versions and their refs are listed
in the `Justfile`. Release notes and the blog belong to the site and stay here.

The screenshots in `static/screens/` come from hypervisor pull requests #1515,
#1517, #1448 and #1583.

Crate docs are not published: run `cargo doc --no-deps --workspace --open` in a
checkout of the source.

Cloudflare Pages redirects every `.html` address to the same address without the
extension. So a link to `/docs/latest/guide/install.html` lands on
`/docs/2027.1.0/guide/install`: `latest` is an entry point, and the address that
stays in the browser names the version.

## Build

Install [Zola](https://www.getzola.org),
[mdBook](https://rust-lang.github.io/mdBook/), [lychee](https://lychee.cli.rs)
and [just](https://just.systems), for example with
`brew install zola mdbook lychee just`. CI pins their versions in
`ci/install-tools.sh`.

The hypervisor repository is private on Forgejo for now, so cloning it needs
`FORGE_TOKEN`, a Forgejo token that can read it. To build the docs from a local checkout instead, for example a branch
that is not merged yet, set `HYPERVISOR_SRC` to the checkout's path.

```sh
just build    # dist/: the site and every version, links checked
HYPERVISOR_SRC=../hypervisor just build   # the docs from a local checkout
just serve    # build, then serve dist/ as Cloudflare Pages does (needs Node)
zola serve    # the Zola pages only, reloaded as you edit
```

## Deploy

`.github/workflows/site.yml` builds every pull request. A push to `main`
deploys the live site; running the workflow by hand on another branch deploys a
preview of it. A daily run rebuilds the site while a version's docs follow
hypervisor's `main`. The workflow needs three repository secrets:

*   `FORGE_TOKEN`: a Forgejo token with only the `read:repository` scope, to
    clone the hypervisor repository. It goes away when that repository is
    public.

*   `CLOUDFLARE_API_TOKEN`: an API token with the **Cloudflare Pages: Edit**
    permission on the account.
*   `CLOUDFLARE_ACCOUNT_ID`: the account's ID.

## Third-party files

*   `docs-theme/api/redoc.standalone.js` is [Redoc](https://github.com/Redocly/redoc)
    2.5.4 (MIT, see the `LICENSE.txt` beside it), vendored so that the API
    reference needs no CDN. Redoc 3 is not used: it sends telemetry by default
    and loads its icons from a CDN.
*   The mark and the starfield in `static/` are drawn from
    `crates/ui/src/brand.rs` in the hypervisor repository.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Security problems go to
[SECURITY.md](SECURITY.md); for help, see [SUPPORT.md](SUPPORT.md). The three
files are copies of the PerseidHV organization's defaults in
[PerseidHV/.github](https://github.com/PerseidHV/.github); change them there
first.
