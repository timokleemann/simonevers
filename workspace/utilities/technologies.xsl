<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="technologies">
  <xsl:for-each select="entry">
	<xsl:variable name="path" select="concat($root, '/', $language, '/', $root-page, '/technology/', title/@handle)"/>
    <div class="col-md-4 my-3">
      <div class="card card-hover d-block mb-4 box-shadow">
        <xsl:choose>
          <xsl:when test="image">
	        <a href="{$path}">
            	<img class="image" src="{$root}/image/2/900/600/5{image/@path}/{image/filename}" alt="{title[@lang = $language]}"/>
	        </a>
          </xsl:when>
          <xsl:otherwise>
            <div class="image"></div>
          </xsl:otherwise>
        </xsl:choose>
        <div class="card-body">
          	<h3 class="card-title">
	        	<xsl:value-of select="title[@lang = $language]"/>
	      	</h3>
			<a class="btn btn-primary" href="{$path}">
				<xsl:call-template name="dictionary">
					<xsl:with-param name="key" select="'more'"/>
				</xsl:call-template>
			</a>
        </div>
      </div>
    </div>
  </xsl:for-each>
</xsl:template>

<xsl:template match="technology">

	<xsl:for-each select="entry">
		
		<div class="row">
			
			<div class="col-lg-3">

				<xsl:if test="image">
					<img id="image" class="mb-5" src="{$root}/image/2/900/600/5{image/@path}/{image/filename}" alt="{title[@lang = $language]}"/>
				</xsl:if>
				
			</div>
			
			<div class="col-lg-6">
				
				<xsl:copy-of select="body[@lang = $language]/*"/>
				
				<a class="btn btn-primary mb-5" href="{$root}/{$language}/ipc/technologies">
					<xsl:call-template name="dictionary">
						<xsl:with-param name="key" select="'back'"/>
					</xsl:call-template>
				</a>
			
			</div>
			
			<div class="col-lg-3">
				
				<xsl:apply-templates select="/data/technologies-submenu"/>
				
			</div>
			
		</div>

	</xsl:for-each>

</xsl:template>

<xsl:template match="technologies-submenu">
	<div class="list-group">
		<xsl:for-each select="entry">
		  <a class="list-group-item list-group-item-action" href="{$root}/{$language}/ipc/technology/{title[@lang = 'en']/@handle}">
		    <xsl:if test="title[@lang = 'en']/@handle = $entry">
		      <xsl:attribute name="class">list-group-item list-group-item-action active</xsl:attribute>
		    </xsl:if>
		    <xsl:value-of select="title[@lang = $language]"/>
		  </a>
		</xsl:for-each>
  	</div>
</xsl:template>

</xsl:stylesheet>
