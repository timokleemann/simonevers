<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/team.xsl"/>
<xsl:import href="../utilities/milestones.xsl"/>

<xsl:variable name="nav-key" select="'about-us'"/>

<xsl:template match="data">

	<div class="bg-white">

		<div class="container py-5">

			<div class="row">

				<div class="col-md-12">
					
					<xsl:apply-templates select="page"/>
					
				</div>
				
			</div>
			
			<!-- <div class="row">
				
				<div class="col-md-12">
					
					<xsl:apply-templates select="milestones"/>

				</div>

			</div> -->
			
			<div class="row py-5">
				
				<div class="col-md-12">
				
					<h2 class="h3 py-2">
						<xsl:call-template name="dictionary">
							<xsl:with-param name="key" select="'ibe-team'"/>
						</xsl:call-template>
					</h2>
					
				</div>
				
				<xsl:apply-templates select="team"/>

			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
