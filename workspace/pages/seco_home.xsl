<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="../utilities/master.xsl"/>
<xsl:import href="../utilities/introductions.xsl"/>
<xsl:import href="../utilities/values.xsl"/>
<xsl:import href="../utilities/businesses.xsl"/>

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

				<xsl:apply-templates select="values"/>

			</div>
		
		</div>
		
	</div>

	<div class="container">

		<div class="row">
				
			<div class="col-md-12">
		
				<h2 class="text-center text-white py-5">
					<xsl:call-template name="dictionary">
						<xsl:with-param name="key" select="'business-fields'"/>
					</xsl:call-template>
				</h2>
			
			</div>
		
		</div>
	
	</div>
		
	<div class="bg-white">
		
		<div class="container">
			
			<div class="row py-5">
			
				<xsl:apply-templates select="businesses"/>
				
			</div>

		</div>

	</div>

</xsl:template>

</xsl:stylesheet>
