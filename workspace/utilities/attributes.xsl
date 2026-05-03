<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="attributes">

	<xsl:for-each select="entry">

    <div class="col-md-3 py-2 text-dark">
    	<i class="fas {icon} fa-3x mb-3 text-primary"></i>
		<p><strong><xsl:value-of select="body[@lang = $language]"/></strong></p>
    </div>

	</xsl:for-each>

</xsl:template>

</xsl:stylesheet>
