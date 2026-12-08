#!/usr/bin/env node

/**
 * Copies CHANGELOG.md into the Docusaurus docs folder, if it exists.
 *
 * Usage:
 *   node scripts/copy-changelog.js [source] [destinationDir]
 *
 * Defaults:
 *   source         ../CHANGELOG.md (the repository root, one level above the site)
 *   destinationDir ./docs
 *
 * Relative paths are resolved from the site folder (the parent of this script's folder).
 */
const fs = require('fs');
const path = require('path');

const siteDir = path.resolve(__dirname, '..');
const source = path.resolve(siteDir, process.argv[2] || path.join('..', 'CHANGELOG.md'));
const destinationDir = path.resolve(siteDir, process.argv[3] || '');
const destination = path.join(destinationDir, 'CHANGELOG.md');

if (!fs.existsSync(source)) {
  console.log(`No changelog found at ${source}, skipping.`);
  process.exit(0);
}

const frontMatter = ['title: Changelog'];

let content = fs.readFileSync(source, 'utf8').replace(/^﻿/, '');
const existing = content.match(/^---\r?\n([\s\S]*?)\r?\n---(\r?\n|$)/);

if (existing) {
  // Merge into the changelog's own front matter, replacing any title/sidebar_position it already sets.
  const kept = existing[1]
    .split(/\r?\n/)
    .filter((line) => !/^(title|sidebar_position)\s*:/.test(line));
  content = `---\n${[...frontMatter, ...kept].join('\n')}\n---\n${content.slice(existing[0].length)}`;
} else {
  content = `---\n${frontMatter.join('\n')}\n---\n\n${content}`;
}

fs.mkdirSync(destinationDir, { recursive: true });
fs.writeFileSync(destination, content);
console.log(`Copied ${source} -> ${destination}`);
