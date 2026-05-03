<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/history.xsl"/>

<xsl:variable name="nav-key" select="'history'"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">

				<div class="col-md-8 pb-5">

					<xsl:apply-templates select="page"/>

				</div>

				<div class="col-md-4">

					<xsl:apply-templates select="eras"/>

				</div>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
