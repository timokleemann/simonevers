<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template name="dictionary">
  <xsl:param name="key"/>
  <xsl:value-of select="/data/dictionary/entry[key=$key]/word[@lang=$language]"/>
</xsl:template>

</xsl:stylesheet>
