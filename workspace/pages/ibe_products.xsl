<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/products.xsl"/>

<xsl:variable name="nav-key" select="'product-groups'"/>
<xsl:variable name="title">
	<xsl:variable name="group-id" select="//products//entry/group/item/@id"/>
	<xsl:value-of select="//product-groups/entry[@id=$group-id]/title[@lang=$language]"/>
</xsl:variable>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<xsl:apply-templates select="products"/>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
