<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" indent="yes"/>
<xsl:template match="/page">
<html>
<head>
<title>XML to CSS</title>
<style>
    body {
        font-family: Arial;
        background-color: #f5f5f5;
    }
    .header {
        background-color: green;
        color: white;
        font-size: 22px;
        text-align: center;
        padding: 10px;
        font-weight: bold;
    }
    .section {
        border: 1px solid #ddd;
        margin: 15px;
        padding: 10px;
        background-color: #fafafa;
        text-align: center;
    }
    .title {
        color: green;
        font-weight: bold;
        font-size: 18px;
        margin-bottom: 6px;
    }
</style>
</head>

<body>

<div class="header">
    <xsl:value-of select="header"/>
</div>

<xsl:for-each select="section">
    <div class="section">
        <div class="title">
            <xsl:value-of select="title"/>
        </div>

        <xsl:for-each select="item">
            <div style="color:{@color}">
                <xsl:value-of select="."/>
            </div>
        </xsl:for-each>

    </div>
</xsl:for-each>

</body>
</html>
</xsl:template>

</xsl:stylesheet>