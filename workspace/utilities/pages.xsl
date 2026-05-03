<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="page">
  <xsl:for-each select="entry">
    <xsl:copy-of select="body[@lang = $language]/*"/>
  </xsl:for-each>
</xsl:template>

</xsl:stylesheet>
