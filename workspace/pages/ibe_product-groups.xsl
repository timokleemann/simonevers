<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/product-groups.xsl"/>

<xsl:variable name="nav-key" select="'product-groups'"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">
				
				<div class="col-lg-12">
					
					<xsl:apply-templates select="page"/>
					
				</div>

				<xsl:apply-templates select="product-groups"/>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>