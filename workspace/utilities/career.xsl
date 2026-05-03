<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="career">
  	<xsl:for-each select="entry">
	  	
	  	<div class="row mb-5">
		  	
		  	<div class="col-md-12">
			  	
			  	<h2><xsl:value-of select="catch-phrase[@lang = $language]"/></h2>
			  	
		  	</div>
		  	
	  	</div>
	    
	    <div class="row mb-5">

			<div class="col-md-8">

				<xsl:copy-of select="upper-body[@lang = $language]/*"/>

			</div>

			<div class="col-md-4 my-5">

				<xsl:if test="upper-image">
					<img width="100%" src="{$root}/image/2/600/400/5{upper-image/@path}/{upper-image/filename}" alt=""/>
	        	</xsl:if>

			</div>

		</div>
		
		<div class="row mb-5">

			<div class="col-md-3 mb-3">

				<xsl:if test="lower-image">
					<img width="100%" src="{$root}/image/2/600/400/5{lower-image/@path}/{lower-image/filename}" alt=""/>
	        	</xsl:if>

			</div>

			<div class="col-md-9">

				<xsl:copy-of select="lower-body[@lang = $language]/*"/>

			</div>

		</div>
		
		<div class="row">
			
			<div class="col-md-12">
				<a class="btn btn-primary" href="mailto:{e-mail}">
					<xsl:call-template name="dictionary">
						<xsl:with-param name="key" select="'apply-now'"/>
					</xsl:call-template>
				</a>
			</div>
			
		</div>
	    
  	</xsl:for-each>
</xsl:template>

</xsl:stylesheet>