<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="teasers">
  <xsl:for-each select="entry">
	<xsl:variable name="path" select="concat($root, '/', $language, '/', unit/item, '/', path)"/>
    <div class="col-md-4">
      <div class="card card-hover d-block mb-4 box-shadow">
        <xsl:if test="image">
	        <a href="{$path}">
				<img class="image" src="{$root}/image/2/900/600/5{image/@path}/{image/filename}" alt="{title[@lang = $language]}"/>
	        </a>
		</xsl:if>
        <div class="card-body">
          <h2 class="card-title">
            <xsl:value-of select="title[@lang = $language]"/>
          </h2>
          <p class="card-text">
            <xsl:value-of select="body[@lang = $language]"/>
          </p>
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
