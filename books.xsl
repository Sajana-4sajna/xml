<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" indent="yes"/>

<xsl:template match="/books">
<html>
<head>
    <title>Book List</title>
    <style>
        body {
            font-family: "Times New Roman";
        }
        h1 {
            font-size: 36px;
            font-weight: bold;
        }
        table {
            border-collapse: collapse;
            width: 90%;
        }
        th, td {
            border: 2px solid black;
            padding: 6px;
            font-size: 18px;
        }
        th {
            text-align: center;
            font-weight: bold;
        }
    </style>
</head>

<body>

<h1>Book List</h1>

<table>
    <tr>
        <th>Title</th>
        <th>Author</th>
        <th>Publisher</th>
        <th>Edition</th>
        <th>Price</th>
    </tr>

    <xsl:for-each select="book">
        <tr>
            <td><xsl:value-of select="title"/></td>
            <td><xsl:value-of select="author"/></td>
            <td><xsl:value-of select="publisher"/></td>
            <td><xsl:value-of select="edition"/></td>
            <td><xsl:value-of select="price"/></td>
        </tr>
    </xsl:for-each>

</table>

</body>
</html>
</xsl:template>

</xsl:stylesheet>