<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" indent="yes"/>

  <xsl:key name="categoryGroup" match="product" use="category" />

  <xsl:template match="/products">
    <root>
      <xsl:for-each select="product[quantity >= 10][count(. | key('categoryGroup', category)[1]) = 1]">
        
        <category name="{category}">
          
          <xsl:for-each select="key('categoryGroup', category)[quantity >= 10]">
            <xsl:sort select="price" data-type="number" order="descending"/>
            
            <product name="{productname}">
              <price><xsl:value-of select="price"/></price>
              <quantity><xsl:value-of select="quantity"/></quantity>
              
              <total-price>
                <xsl:value-of select="price * quantity"/>
              </total-price>
            </product>
            
          </xsl:for-each>
        </category>
        
      </xsl:for-each>
    </root>
  </xsl:template>
</xsl:stylesheet>

