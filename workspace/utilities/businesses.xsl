<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="businesses">
  	<xsl:for-each select="entry">
    	<xsl:variable name="path" select="concat($root, '/', $language, '/', unit/item/@handle, '/home')"/>
		<div class="col-md-6 my-3">
    		<div class="card card-hover d-block">
				<div class="card-header">
					<a href="{$path}">
						<img class="card-logo" src="{$root}/image/2/0/40/5/images/{unit/item}_logo.png" alt="{name}"/>
	          		</a>
	        	</div>
				<xsl:if test="$current-page = 'business'">
		        	<a href="{$path}">
		        		<img class="card-img rounded-0" src="{$root}/image/2/750/500/5{image/@path}/{image/filename}" alt="{name}"/>
		        	</a>
	        	</xsl:if>
				<div class="card-body">
					<h5 class="card-title">
						<xsl:value-of select="name"/>
					</h5>
					<div class="card-text">
						<xsl:copy-of select="body[@lang = $language]/*"/>
					</div>
					<a href="{$path}" class="btn btn-primary">
						<xsl:call-template name="dictionary">
							<xsl:with-param name="key" select="'more'"/>
			        	</xsl:call-template>
	          		</a>
	        	</div>
	      	</div>
		</div>
 	</xsl:for-each>
</xsl:template>

</xsl:stylesheet>
