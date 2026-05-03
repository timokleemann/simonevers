<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="languages">
	<nav>
		<xsl:for-each select="entry">
			<xsl:variable name="url">
				<xsl:choose>
					<xsl:when test="$current-path = '/'">
						<xsl:value-of select="/data/multilingual/languages/language[not(@current = 'yes')]"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:call-template name="string-replace">
							<xsl:with-param name="haystack" select="$current-path" />
							<xsl:with-param name="search" select="concat('/', $language)" />
							<xsl:with-param name="replace" select="concat('/', code)" />
						</xsl:call-template>
					</xsl:otherwise>	
				</xsl:choose>
			</xsl:variable>
			<a class="small text-white pl-3" href="{$url}">
				<xsl:if test="code = $language">
					<xsl:attribute name="class">small text-muted pl-3</xsl:attribute>
				</xsl:if>
				<xsl:value-of select="name"/>
			</a>
		</xsl:for-each>
	</nav>
</xsl:template>

</xsl:stylesheet>
