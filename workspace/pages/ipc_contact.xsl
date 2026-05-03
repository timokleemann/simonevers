<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/messages.xsl"/>
<xsl:import href="../utilities/contact.xsl"/>
<xsl:import href="../utilities/subsidiaries.xsl"/>

<xsl:variable name="nav-key" select="'contact'"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">

				<div class="col-md-8">

					<xsl:call-template name="messages"/>

				</div>

				<div class="col-md-4 pt-2">

					<xsl:apply-templates select="contact"/>

				</div>

			</div>

		</div>

		<div class="bg-light">

			<div class="container">

				<div class="row py-5">

					<xsl:apply-templates select="subsidiaries"/>

				</div>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
