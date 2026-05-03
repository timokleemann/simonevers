<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="milestones">
	<h2 class="h3 pt-4 pb-2">
		<xsl:call-template name="dictionary">
			<xsl:with-param name="key" select="'ibe-history'"/>
		</xsl:call-template>
	</h2>
	<ul class="nav nav-tabs" id="myTab" role="tablist">
		<xsl:for-each select="entry">
			<li class="nav-item">
		    	<a class="nav-link" id="tab-{year}" data-toggle="tab" href="#year-{year}" role="tab" aria-controls="year-{year}" aria-selected="true">
			    	<xsl:if test="position() &lt; 2">
				    	<xsl:attribute name="class">nav-link active</xsl:attribute>
			    	</xsl:if>
			    	<xsl:value-of select="year"/>
			    </a>
		  	</li>
		</xsl:for-each>
	</ul>
	<div class="tab-content py-2" id="myTabContent">
		<xsl:for-each select="entry">
		  	<div class="tab-pane fade" id="year-{year}" role="tabpanel" aria-labelledby="tab-{year}">
			  	<xsl:if test="position() &lt; 2">
				    <xsl:attribute name="class">tab-pane fade show active</xsl:attribute>
			    </xsl:if>
		  		<xsl:copy-of select="body[@lang = $language]/*"/>
			</div>
		</xsl:for-each>
	</div>
</xsl:template>

</xsl:stylesheet>
