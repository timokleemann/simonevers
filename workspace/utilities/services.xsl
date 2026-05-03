<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="services">
  	<xsl:for-each select="entry">
	    <div class="col-md-4 my-4">
	      	<h2 class="h5">
	        	<i class="fas {icon} fa-lg text-primary mr-2 mb-2"></i>
	        	<xsl:value-of select="title[@lang = $language]"/>
	      	</h2>
	      	<xsl:copy-of select="body[@lang = $language]/*"/>
	    </div>
  	</xsl:for-each>
    <a href="{$root}/{$language}/{$root-page}/contact" class="btn btn-primary">
    	<xsl:call-template name="dictionary">
        	<xsl:with-param name="key" select="'contact'"/>
    	</xsl:call-template>
	</a>
</xsl:template>

</xsl:stylesheet>
