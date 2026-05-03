<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">

<xsl:template match="navigation">
	<xsl:for-each select="entry">
		<a class="nav-item nav-link pl-lg-4" href="{$root}/{$language}/{$root-page}{path}">
			<xsl:if test="key = $nav-key">
				<xsl:attribute name="class">nav-item nav-link pl-lg-4 active</xsl:attribute>
			</xsl:if>
			<xsl:value-of select="title[@lang = $language]"/>
		</a>
	</xsl:for-each>
</xsl:template>

</xsl:stylesheet>
