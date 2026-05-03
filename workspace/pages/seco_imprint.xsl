<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/imprint.xsl"/>

<xsl:variable name="nav-key" select="''"/>

<xsl:variable name="title">
	<xsl:call-template name="dictionary">
		<xsl:with-param name="key" select="'imprint'"/>
	</xsl:call-template>
</xsl:variable>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">

				<div class="col-md-8">

					<xsl:apply-templates select="page"/>
					
					<xsl:call-template name="privacy-notice"/>

				</div>

				<div class="col-md-4 pt-2">

					<xsl:apply-templates select="imprint"/>

				</div>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
