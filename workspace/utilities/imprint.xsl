<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="imprint">

	<xsl:for-each select="entry">

    <address class="preserve-line-breaks">
      <strong>
		<xsl:call-template name="dictionary">
			<xsl:with-param name="key" select="'address'"/>
		</xsl:call-template>
	  </strong><br/>
      <xsl:value-of select="company-name"/><br/>
      <xsl:value-of select="address"/><br/>
			<xsl:call-template name="dictionary">
				<xsl:with-param name="key" select="'germany'"/>
			</xsl:call-template>
    </address>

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

    <address>
      <strong>
        <xsl:call-template name="dictionary">
          <xsl:with-param name="key" select="'responsible-for-contents'"/>
        </xsl:call-template>
      </strong><br/>
      <xsl:value-of select="ceo"/>
    </address>

    <address>
      <strong>
        <xsl:call-template name="dictionary">
          <xsl:with-param name="key" select="'register-court'"/>
        </xsl:call-template>
      </strong><br/>
      <xsl:value-of select="register-court"/>
    </address>

    <address>
      <strong>
        <xsl:call-template name="dictionary">
          <xsl:with-param name="key" select="'hrb-number'"/>
        </xsl:call-template>
      </strong><br/>
      <xsl:value-of select="hrb-number"/>
    </address>

    <address>
      <strong>
        <xsl:call-template name="dictionary">
          <xsl:with-param name="key" select="'sales-tax-id-number'"/>
        </xsl:call-template>
      </strong><br/>
      <xsl:value-of select="sales-tax-id-number"/>
    </address>

    <address>
      <strong>
        <xsl:call-template name="dictionary">
          <xsl:with-param name="key" select="'ceo'"/>
        </xsl:call-template>
      </strong><br/>
      <xsl:value-of select="ceo"/>
    </address>
    
	<address>
		<strong>Web design</strong><br/>
		<a href="https://www.designbits.de">DesignBits</a>
	</address>

	</xsl:for-each>

</xsl:template>

<xsl:template name="privacy-notice">
	<xsl:if test="imprint//privacy-notice">
		<xsl:for-each select="imprint//privacy-notice[@lang = $language]">
			<a href="{$workspace}{@path}/{filename}" class="btn btn-secondary">
		        <xsl:call-template name="dictionary">
		        	<xsl:with-param name="key" select="'privacy-notice'"/>
		        </xsl:call-template>
			</a>
		</xsl:for-each>
	</xsl:if>
</xsl:template>

</xsl:stylesheet>
