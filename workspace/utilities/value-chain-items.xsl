<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="value-chain-item">

	<xsl:for-each select="entry">
		
		<div class="row">
			
			<div class="col-lg-4">

				<xsl:if test="image">
					<img id="image" class="mb-5" src="{$root}/image/2/900/600/5{image/@path}/{image/filename}" alt="{title[@lang = $language]}"/>
				</xsl:if>
				
			</div>
			
			<div class="col-lg-4">
				
				<xsl:copy-of select="body[@lang = $language]/*"/>
				
				<a class="btn btn-primary mb-3" href="{$root}/{$language}/{$root-page}/contact">
					<xsl:call-template name="dictionary">
						<xsl:with-param name="key" select="'contact'"/>
					</xsl:call-template>
				</a>
			
			</div>
			
			<div class="col-lg-4">
				
				<xsl:apply-templates select="/data/value-chain-items"/>
				
			</div>
			
		</div>

	</xsl:for-each>

</xsl:template>

<xsl:template match="value-chain-items">
	<div class="list-group">
		<xsl:for-each select="entry">
		  	<a class="list-group-item list-group-item-action" href="{$root}/{$language}/ipc/value-chain/{title[@lang = 'en']/@handle}">
		    	<xsl:if test="$entry = title[@lang = 'en']/@handle or $entry = '' and position() &lt; 2">
					<xsl:attribute name="class">list-group-item list-group-item-action active</xsl:attribute>
		    	</xsl:if>
				<xsl:value-of select="title[@lang = $language]"/>
		  	</a>
		</xsl:for-each>
  	</div>
</xsl:template>

</xsl:stylesheet>
