<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/businesses.xsl"/>

<xsl:variable name="nav-key" select="'business'"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">
				
				<div class="col-md-12">
					
					<h2 class="h4">
						<xsl:call-template name="dictionary">
							<xsl:with-param name="key" select="'business-fields'"/>
						</xsl:call-template>
					</h2>
					
				</div>
				
				<xsl:apply-templates select="businesses"/>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
