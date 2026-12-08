import clsx from 'clsx';
import {useWindowSize} from '@docusaurus/theme-common';
import Layout from '@theme/Layout';
import MDXContent from '@theme/MDXContent';
import TOC from '@theme/TOC';
import TOCCollapsible from '@theme/TOCCollapsible';
// Resolved to the site folder's changelog.md by plugins/changelog-page.js
import Changelog, {frontMatter, toc} from '@changelog';
import styles from './styles.module.css';

// Laid out like a page from the docs folder: the content on the left and its table of
// contents on the right, or collapsed above the content on smaller screens.
export default function ChangelogPage() {
  const windowSize = useWindowSize();
  const minHeadingLevel = frontMatter?.toc_min_heading_level;
  const maxHeadingLevel = frontMatter?.toc_max_heading_level;
  const showTOC = !frontMatter?.hide_table_of_contents && toc.length > 0;
  const showDesktopTOC = showTOC && (windowSize === 'desktop' || windowSize === 'ssr');

  return (
    <Layout title={frontMatter?.title ?? 'Changelog'} description="Changelog">
      <main className="container margin-vert--lg">
        <div className="row">
          <div className={clsx('col', showTOC && styles.contentCol)}>
            <article className={styles.content}>
              {showTOC && (
                <TOCCollapsible
                  toc={toc}
                  minHeadingLevel={minHeadingLevel}
                  maxHeadingLevel={maxHeadingLevel}
                  className={styles.tocMobile}
                />
              )}
              <MDXContent>
                <Changelog />
              </MDXContent>
            </article>
          </div>
          {showDesktopTOC && (
            <div className="col col--3">
              <TOC toc={toc} minHeadingLevel={minHeadingLevel} maxHeadingLevel={maxHeadingLevel} />
            </div>
          )}
        </div>
      </main>
    </Layout>
  );
}
