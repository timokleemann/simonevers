<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="subsidiaries">

	<div class="col-md-12">

		<h3 class="pb-4">SECO International</h3>

	</div>

	<xsl:for-each select="entry">

    <div class="col-md-3">

		<img class="flag" src="{$workspace}/images/flags/{country/@handle}.svg" alt="{country}"/>

		<address>
			<strong><xsl:value-of select="country"/></strong><br/>
			<span class="email"><xsl:value-of select="email"/></span><br/>
			<xsl:value-of select="telephone"/><br/>
			<a href="{url}"><xsl:value-of select="url"/></a>
		</address>

    </div>

	</xsl:for-each>

</xsl:template>

</xsl:stylesheet>
