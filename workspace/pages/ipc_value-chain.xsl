<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/value-chain-items.xsl"/>

<xsl:variable name="nav-key" select="'value-chain'"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">
				
				<div class="col-md-12">
			
					<xsl:apply-templates select="value-chain-item"/>
				
				</div>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
