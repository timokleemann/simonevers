<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="contact">

	<xsl:for-each select="entry">

	    <address class="preserve-line-breaks">
	      	<strong><xsl:value-of select="company-name"/></strong><br/>
		  	<xsl:value-of select="address"/><br/>
			<xsl:call-template name="dictionary">
				<xsl:with-param name="key" select="'germany'"/>
			</xsl:call-template>
	    </address>
	
<!--
	    <address class="preserve-line-breaks">
	      	<strong>
				<xsl:call-template name="dictionary">
					<xsl:with-param name="key" select="'postal-address'"/>
				</xsl:call-template>
			</strong><br/>
			<xsl:value-of select="postal-address"/><br/>
			<xsl:call-template name="dictionary">
				<xsl:with-param name="key" select="'germany'"/>
			</xsl:call-template>
	    </address>
-->
	
	    <address>
	    	<strong>
				<xsl:call-template name="dictionary">
					<xsl:with-param name="key" select="'telephone'"/>
				</xsl:call-template>
			</strong><br/>
			<xsl:value-of select="telephone"/>
	    </address>
	
	    <address>
	      <strong>Fax</strong><br/>
	      <xsl:value-of select="fax"/>
	    </address>
	
	    <address>
	      	<strong>
				<xsl:call-template name="dictionary">
					<xsl:with-param name="key" select="'email'"/>
				</xsl:call-template>
			</strong><br/>
			<span class="email">
	        	<xsl:value-of select="email"/>
	      	</span>
	    </address>

	</xsl:for-each>

</xsl:template>

</xsl:stylesheet>
