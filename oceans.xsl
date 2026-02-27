<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="html" indent="yes"/>
  <xsl:template match="/oceans">
    <html>
      <head>
        <title>Oceans</title>
        <style>
          .ocean-container {
            border: 2px solid #c6d4ef;
            background-color: #f8fafd;
            width: 700px;
            margin: 24px auto;
            padding: 16px 24px 24px 24px;
            border-radius: 4px;
            font-family: Arial, sans-serif;
          }
          .ocean-title {
            font-size: 1.2em;
            font-weight: bold;
            background-color: #c6d4ef;
            padding: 6px 18px;
            margin: -16px -24px 18px -24px;
            border-radius: 4px 4px 0 0;
          }
          .ocean-entry {
            margin-bottom: 18px;
          }
          .ocean-name {
            font-size: 1em;
            font-weight: bold;
            margin-bottom: 2px;
          }
          .ocean-area,
          .ocean-depth {
            margin-left: 16px;
            font-size: 0.95em;
          }
        </style>
      </head>
      <body>
        <div class="ocean-container">
          <div class="ocean-title">
            <xsl:value-of select="title"/>
          </div>
          <xsl:for-each select="ocean">
            <div class="ocean-entry">
              <div class="ocean-name">
                <xsl:value-of select="name"/>
              </div>
              <div class="ocean-area">
                Area: <xsl:value-of select="area"/>
              </div>
              <div class="ocean-depth">
                Mean depth: <xsl:value-of select="mean_depth"/>
              </div>
            </div>
          </xsl:for-each>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
