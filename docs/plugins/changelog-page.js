// @ts-check

// This runs in Node.js - Don't use client-side code here (browser APIs, JSX...)

import fs from 'fs';
import path from 'path';

/**
 * Returns the path of changelog.md (any case, e.g. CHANGELOG.md as copied by
 * scripts/copy-changelog.js) in the site folder, next to introduction.md, or undefined.
 *
 * @param {string} siteDir
 * @returns {string | undefined}
 */
export function findChangelog(siteDir) {
  const file = fs.readdirSync(siteDir).find((name) => name.toLowerCase() === 'changelog.md');
  return file ? path.join(siteDir, file) : undefined;
}

/**
 * Serves the site folder's changelog.md as a /changelog page. Does nothing when there is no changelog.
 *
 * @type {import('@docusaurus/types').PluginModule}
 */
export default function changelogPagePlugin(context) {
  const changelogPath = findChangelog(context.siteDir);

  return {
    name: 'changelog-page',
    configureWebpack: () =>
      changelogPath ? {resolve: {alias: {'@changelog': changelogPath}}} : {},
    contentLoaded: async ({actions}) => {
      if (!changelogPath) {
        return;
      }
      actions.addRoute({
        path: `${context.baseUrl.replace(/\/$/, '')}/changelog`,
        component: '@site/src/components/ChangelogPage',
        exact: true,
      });
    },
  };
}
