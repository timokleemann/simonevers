<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	
<xsl:template match="eras">
  	<div class="list-group my-3">
		<a class="list-group-item list-group-item-action" href="{$root}/{$language}/seco/history">
			<xsl:if test="$current-page = 'history'">
				<xsl:attribute name="class">list-group-item list-group-item-action active</xsl:attribute>
			</xsl:if>
			<xsl:call-template name="dictionary">
				<xsl:with-param name="key" select="'introduction'"/>
			</xsl:call-template>
		</a>
		<xsl:for-each select="entry">
		  <a class="list-group-item list-group-item-action" href="{$root}/{$language}/seco/history/era/{title[@lang = 'en']/@handle}">
		    <xsl:if test="title[@lang = 'en']/@handle = $entry">
		      <xsl:attribute name="class">list-group-item list-group-item-action active</xsl:attribute>
		    </xsl:if>
		    <xsl:value-of select="title[@lang = $language]"/>
		  </a>
		</xsl:for-each>
  	</div>
</xsl:template>

<xsl:template match="era">
	<xsl:for-each select="entry">
		<xsl:if test="image">
			<img id="history" src="{$root}/image/2/1280/420/5{image/@path}/{image/filename}" alt="Image" class="mt-3" />
		</xsl:if>
	</xsl:for-each>
</xsl:template>

<xsl:template match="years">
  <table class="table my-3">
    <tbody>
      <xsl:for-each select="entry">
        <tr>
          <th><xsl:value-of select="year[@lang = $language]"/></th>
          <td><xsl:copy-of select="body[@lang = $language]/*"/></td>
        </tr>
      </xsl:for-each>
    </tbody>
  </table>
</xsl:template>

</xsl:stylesheet>
