<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
                xmlns:html="http://w3.org"
                xmlns:sitemap="http://sitemaps.org"
                xmlns:xsl="http://w3.org">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html xmlns="http://w3.org" lang="ru">
      <head>
        <title>Карта сайта — ЖилКомСервис</title>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <style type="text/css">
          body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            color: #1f2937;
            background-color: #f9fafb;
            margin: 0;
            padding: 40px 20px;
          }
          .container {
            max-width: 960px;
            margin: 0 auto;
            background: #ffffff;
            padding: 32px;
            border-radius: 12px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
          }
          h1 {
            margin: 0 0 8px;
            font-size: 24px;
            color: #111827;
          }
          p.desc {
            margin: 0 0 24px;
            color: #6b7280;
            font-size: 14px;
          }
          table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
          }
          th {
            text-align: left;
            padding: 12px 16px;
            background-color: #f3f4f6;
            color: #374151;
            font-weight: 600;
            border-bottom: 2px solid #e5e7eb;
          }
          td {
            padding: 12px 16px;
            border-bottom: 1px solid #e5e7eb;
          }
          tr:hover td {
            background-color: #f9fafb;
          }
          a {
            color: #2563eb;
            text-decoration: none;
            word-break: break-all;
          }
          a:hover {
            text-decoration: underline;
          }
          .badge {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 9999px;
            font-size: 12px;
            font-weight: 500;
            background-color: #eff6ff;
            color: #1d4ed8;
          }
        </style>
      </head>
      <body>
        <div class="container">
          <h1>XML Sitemap — ЖилКомСервис</h1>
          <p class="desc">
            Карта сайта для поисковых систем. Всего страниц в индексе:
            <strong><xsl:value-of select="count(sitemap:urlset/sitemap:url)"/></strong>.
          </p>
          <table>
            <thead>
              <tr>
                <th>URL страницы</th>
                <th>Приоритет</th>
                <th>Частота</th>
                <th>Обновлено</th>
              </tr>
            </thead>
            <tbody>
              <xsl:for-each select="sitemap:urlset/sitemap:url">
                <tr>
                  <td>
                    <a href="{sitemap:loc}"><xsl:value-of select="sitemap:loc"/></a>
                  </td>
                  <td>
                    <span class="badge"><xsl:value-of select="sitemap:priority"/></span>
                  </td>
                  <td><xsl:value-of select="sitemap:changefreq"/></td>
                  <td><xsl:value-of select="sitemap:lastmod"/></td>
                </tr>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
