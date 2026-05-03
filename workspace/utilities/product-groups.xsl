<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="product-groups">
  <xsl:for-each select="entry">
	<xsl:variable name="path">
		<xsl:choose>
			<xsl:when test="link-to-contact = 'Yes'">
				<xsl:value-of select="concat($root, '/', $language, '/', $root-page, '/contact')"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="concat($root, '/', $language, '/', $root-page, '/products/', title/@handle)"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
    <div class="col-md-4 my-3">
      <div class="card card-hover d-block mb-4 box-shadow">
        <xsl:if test="image">
	        <a href="{$path}">
				<img class="image" src="{$root}/image/2/900/600/5{image/@path}/{image/filename}" alt="{title[@lang = $language]}"/>
	        </a>
        </xsl:if>
        <div class="card-body">
          <h3 class="card-title">
	          <a href="{$path}">
		          <xsl:value-of select="title[@lang = $language]"/>
	          </a>
		  </h3>
        </div>
      </div>
    </div>
  </xsl:for-each>
</xsl:template>

</xsl:stylesheet>
