<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="xml"
	doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN"
	doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd"
	omit-xml-declaration="yes"
	encoding="UTF-8"
	indent="yes" />

<xsl:template match="/">
	<html>
		<head>
			<title>
				<xsl:value-of select="/data/params/page-title"/>
			</title>
			<link rel="stylesheet" type="text/css" media="screen" href="{$workspace}/css/maintenance.css" />
		</head>
		<body>
			<div id="package">
				<h1><xsl:value-of select="/data/params/page-title"/></h1>
				<p><a href="{$root}/">Home</a></p>
			</div>
		</body>
	</html>
</xsl:template>

</xsl:stylesheet>