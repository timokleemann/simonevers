<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/introductions.xsl"/>
<xsl:import href="../utilities/teasers.xsl"/>

<xsl:variable name="nav-key" select="'home'"/>

<xsl:template match="data">

	<div class="intro">

		<xsl:apply-templates select="introduction"/>

	</div>

	<div class="bg-white">

		<div class="container">

			<div class="row text-center">

				<div class="h3 w-75 mx-auto my-5">
					<xsl:apply-templates select="page"/>
				</div>

			</div>

			<div class="row pb-5">

				<xsl:apply-templates select="teasers"/>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
