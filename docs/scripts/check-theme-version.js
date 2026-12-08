#!/usr/bin/env node

/**
 * Warns when the installed theme is older than the latest commit of the branch it was installed from.
 *
 * Reads the .theme-version file the install-theme scripts write in the site folder, then asks GitHub
 * how many commits the branch has gained since the installed commit. It only ever prints a warning:
 * it never fails, so a missing file, no network or a GitHub error just skip the check.
 *
 * Usage:
 *   node scripts/check-theme-version.js
 */
const fs = require('fs');
const path = require('path');

const siteDir = path.resolve(__dirname, '..');
const versionFile = path.join(siteDir, '.theme-version');
const TIMEOUT_MS = 5000;

function readVersionFile() {
  if (!fs.existsSync(versionFile)) {
    return null;
  }
  const info = {};
  for (const line of fs.readFileSync(versionFile, 'utf8').split(/\r?\n/)) {
    const match = line.match(/^\s*([\w-]+)\s*=\s*(.*?)\s*$/);
    if (match) {
      info[match[1]] = match[2];
    }
  }
  return info.repository && info.branch && /^[0-9a-f]{40}$/.test(info.commit || '') ? info : null;
}

async function main() {
  const info = readVersionFile();
  if (!info) {
    // Not installed with install-theme (e.g. the theme's own repository): nothing to compare
    return;
  }
  if (typeof fetch !== 'function') {
    return;
  }

  const url =
    `https://api.github.com/repos/${info.repository}/compare/` +
    `${info.commit}...${encodeURIComponent(info.branch)}`;

  let response;
  try {
    response = await fetch(url, {
      headers: { Accept: 'application/vnd.github+json', 'User-Agent': 'documentation-theme-version-check' },
      signal: AbortSignal.timeout(TIMEOUT_MS),
    });
  } catch {
    return; // offline or too slow
  }
  if (!response.ok) {
    return; // rate limited, branch deleted, commit no longer on GitHub...
  }

  const { status, ahead_by: behindBy } = await response.json();
  if ((status === 'ahead' || status === 'diverged') && behindBy > 0) {
    const branchArg = info.branch === 'master' ? '' : ` -b ${info.branch}`;
    const branchArgPs = info.branch === 'master' ? '' : ` -Branch ${info.branch}`;
    console.warn(
      [
        '',
        `WARNING: the installed theme is out of date.`,
        `  Installed: ${info.repository}@${info.branch} ${info.commit.slice(0, 7)}` +
          (info.date ? ` (${info.date})` : ''),
        `  The ${info.branch} branch has ${behindBy} newer commit${behindBy === 1 ? '' : 's'}.`,
        `  To update, run from the project root:`,
        `    ./install-theme.sh${branchArg} --update`,
        `    .\\install-theme.ps1${branchArgPs} -Update`,
        '',
      ].join('\n'),
    );
  }
}

main().catch(() => {
  // A version check must never break start or build
});
