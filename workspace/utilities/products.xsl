<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="products">
	<div class="row">
	  <xsl:for-each select="entry">
	    <div class="col-md-4 my-3">
	      <div class="card d-block mb-4 box-shadow">
	        <xsl:if test="image">
	          <img style="width:100%;" src="{$root}/image/2/900/600/5{image/@path}/{image/filename}" alt="{title[@lang = $language]}"/>
	        </xsl:if>
	        <div class="card-body">
	          <h3 class="card-title"><xsl:value-of select="title[@lang = $language]"/></h3>
	        </div>
	      </div>
	    </div>
	  </xsl:for-each>
	</div>
	<div class="row">
		<div class="col-md-12">
			<a class="btn btn-primary" href="{$root}/{$language}/{$root-page}/product-groups">
				<xsl:call-template name="dictionary">
					<xsl:with-param name="key" select="'back'"/>
				</xsl:call-template>
			</a>
		</div>
	</div>
</xsl:template>

</xsl:stylesheet>
