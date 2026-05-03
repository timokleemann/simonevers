<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/introductions.xsl"/>
<xsl:import href="../utilities/attributes.xsl"/>
<xsl:import href="../utilities/teasers.xsl"/>

<xsl:variable name="nav-key" select="'home'"/>

<xsl:template match="data">

	<div class="intro">

		<xsl:apply-templates select="introduction"/>

	</div>

	<div class="bg-white">

		<div class="container">

			<div class="row py-5 text-center">

				<xsl:apply-templates select="attributes"/>

			</div>

			<div class="row pb-5">

				<xsl:apply-templates select="teasers"/>

			</div>
			
			<div class="row pb-5 text-center">
				
				<div class="col-md-12">

					<h2>
						<xsl:call-template name="dictionary">
							<xsl:with-param name="key" select="'global-network'"/>
        				</xsl:call-template>		
					</h2>
					
				</div>

			</div>	

		</div>
		
		<div id="map"></div>

	</div>

</xsl:template>

</xsl:stylesheet>
