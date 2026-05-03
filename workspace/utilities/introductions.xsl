<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="introduction">
  <xsl:for-each select="entry">
	<div class="container text-center text-white text-shadow">
	    <h1><xsl:value-of select="title[@lang = $language]"/></h1>
	    <p class="lead text-white"><xsl:value-of select="body[@lang = $language]"/></p>
	</div>
  </xsl:for-each>
</xsl:template>

</xsl:stylesheet>
