<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/technologies.xsl"/>

<xsl:variable name="nav-key" select="'technologies'"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">

				<xsl:apply-templates select="technologies"/>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
