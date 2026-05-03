<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="units">
	<nav>
		<xsl:for-each select="entry">
			<a class="small pr-3 upcase text-white" href="{$root}/{$language}/{title}/home">
				<xsl:if test="title = $root-page">
					<xsl:attribute name="class">small pr-3 upcase text-muted</xsl:attribute>
				</xsl:if>
        <xsl:value-of select="title"/>
      </a>
		</xsl:for-each>
	</nav>
</xsl:template>

</xsl:stylesheet>
