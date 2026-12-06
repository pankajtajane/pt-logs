<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:atom="http://www.w3.org/2005/Atom" exclude-result-prefixes="atom">
  <xsl:output method="html" encoding="UTF-8" doctype-system="about:legacy-compat"/>
  <xsl:template match="/rss">
    <html lang="en-US">
      <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title>RSS | <xsl:value-of select="channel/title"/></title>
        <link rel="icon" href="favicon.svg" type="image/svg+xml"/>
        <link rel="stylesheet" href="css/site.css"/>
      </head>
      <body>
        <header>
          <nav aria-label="Primary">
            <a href="./">Home</a><xsl:text> </xsl:text>
            <a href="updates/">Updates</a><xsl:text> </xsl:text>
            <a href="uses/">Uses</a><xsl:text> </xsl:text>
            <a href="colophon/">Colophon</a><xsl:text> </xsl:text>
            <a href="index.xml" target="_blank" rel="noopener">RSS</a>
          </nav>
        </header>
        <main id="main-content">
          <h1><xsl:value-of select="channel/title"/> RSS feed</h1>
          <p>Follow new entries in your feed reader. Copy the feed link below and add it to your subscriptions.</p>
          <p><a href="{channel/atom:link[@rel='self']/@href}"><xsl:value-of select="channel/atom:link[@rel='self']/@href"/></a></p>
          <section aria-labelledby="entries-heading">
            <h2 id="entries-heading">Latest entries</h2>
            <xsl:for-each select="channel/item">
              <article>
                <h3><a href="{link}"><xsl:value-of select="title"/></a></h3>
                <p><xsl:value-of select="pubDate"/></p>
              </article>
            </xsl:for-each>
          </section>
        </main>
        <footer><p>❤️</p></footer>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
