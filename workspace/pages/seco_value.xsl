<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/values.xsl"/>

<xsl:variable name="title" select="//value//title[@lang = $language]"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<xsl:apply-templates select="value"/>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>