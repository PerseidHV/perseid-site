// Served by the website, not by a version. Adds the site's links and a version dropdown to a page under
// /docs/<version>/, the dropdown filled from /docs/versions.json (newest first). The copy of the docs bundled in the package has neither, so there it does nothing.
(() => {
  const match = location.pathname.match(/^\/docs\/([^/]+)\/(.*)$/);
  if (!match) return;
  const [, current, rest] = match;
  const slot = document.querySelector('[data-version-picker], .right-buttons') ?? document.body;
  const links = document.createElement('nav');
  links.className = 'site-links';
  links.setAttribute('aria-label', 'Website');
  for (const [text, href] of [['Home', '/'], ['Releases', '/releases/'], ['Blog', '/blog/'], ['Download', '/download/']]) {
    const a = document.createElement('a');
    a.href = href;
    a.textContent = text;
    links.append(a);
  }
  slot.prepend(links);
  fetch('/docs/versions.json')
    .then((response) => (response.ok ? response.json() : Promise.reject(response.status)))
    .then((versions) => {
      const select = document.createElement('select');
      select.className = 'version-picker';
      select.setAttribute('aria-label', 'Documentation version');
      for (const version of versions) {
        // /docs/latest/ is a rewrite to the newest version, which the list shows first.
        const selected = version === current || (current === 'latest' && version === versions[0]);
        select.add(new Option(version, version, selected, selected));
      }
      // The same page in the other version; the site's 404 page links to the version list when it does not exist.
      select.addEventListener('change', () => location.assign(`/docs/${select.value}/${rest}${location.hash}`));
      links.after(select);
    })
    .catch(() => {});
})();
