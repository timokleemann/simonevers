<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="team">
  <xsl:for-each select="entry">
    <div class="col-md-3 my-4">
      <xsl:variable name="name" select="concat(first-name, ' ', last-name)"/>
      <xsl:choose>
        <xsl:when test="image">
          <img class="mugshot" src="{$root}/image/2/400/288/5{image/@path}/{image/filename}" alt="{$name}"/>
        </xsl:when>
        <xsl:otherwise>
          <div class="mugshot"></div>
        </xsl:otherwise>
      </xsl:choose>
      <h3 class="h5 mt-3"><xsl:value-of select="$name"/></h3>
      <p><xsl:value-of select="job[@lang = $language]"/></p>
      <p><a href="{$root}/{$root-page}/contact" class="btn btn-primary">
        <xsl:call-template name="dictionary">
          <xsl:with-param name="key" select="'contact'"/>
        </xsl:call-template>
      </a></p>
    </div>
  </xsl:for-each>
</xsl:template>

</xsl:stylesheet>
