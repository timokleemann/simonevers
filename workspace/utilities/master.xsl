<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:import href="date-time.xsl"/>
<xsl:import href="units.xsl"/>
<xsl:import href="languages.xsl"/>
<xsl:import href="navigation.xsl"/>
<xsl:import href="pages.xsl"/>
<xsl:import href="dictionary.xsl"/>
<xsl:import href="copyright.xsl"/>
<xsl:import href="string-replace.xsl"/>

<xsl:output method="html"
    omit-xml-declaration="yes"
    media-type="text/html"
    encoding="utf-8"
    doctype-system="about:legacy-compat"
    indent="no"/>

<xsl:variable name="is-logged-in" select="/data/logged-in-author/author"/>
<xsl:variable name="is-developer" select="$is-logged-in[@user-type = 'developer']"/>
<xsl:variable name="nav-key"/>
<xsl:variable name="background-image">
	<xsl:choose>
		<xsl:when test="$root-page='seco'">hamburg.jpg</xsl:when>
		<xsl:when test="$root-page='ibe'">warehouse.jpg</xsl:when>
		<xsl:when test="$root-page='ipc'">cogs.jpg</xsl:when>
	</xsl:choose>
</xsl:variable>
<xsl:variable name="title" select="//page-title//title[@lang = $language]"/>
<xsl:variable name="entry"/>

<xsl:template match="/">

	<html lang="{$language}">

		<head>
			 <meta charset="utf-8"/>
			 <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
			 <meta name="viewport" content="width=device-width, initial-scale=1"/>
			<title>
				<xsl:value-of select="$website-name"/>
			</title>
			<meta name="description" content="{$website-name}"/>
			<link rel="stylesheet" href="{$workspace}/css/all.css"/>
			<link rel="stylesheet" href="{$workspace}/css/custom.css"/>
		</head>

    <body style="background-image:url('/workspace/images/{$background-image}');">

      <header class="bg-white">

        <div class="bg-dark">
      		<div class="container d-flex justify-content-between py-1">
      			<xsl:apply-templates select="/data/units"/>
      			<xsl:apply-templates select="/data/languages"/>
      		</div>
      	</div>

  		  <nav class="container navbar navbar-expand-lg navbar-light">
  	       <a class="navbar-brand" href="{$root}/{$language}/{$root-page}/home">
             <img src="{$workspace}/images/{$root-page}_logo.png" id="logo" alt="SECO Logo"/>
  	       </a>
  	       <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNavAltMarkup" aria-controls="navbarNavAltMarkup" aria-expanded="false" aria-label="Toggle navigation">
             <span class="navbar-toggler-icon"></span>
  	       </button>

           	<div class="collapse navbar-collapse justify-content-end" id="navbarNavAltMarkup">
            	<div class="navbar-nav">
					<xsl:apply-templates select="/data/navigation"/>
  			  	</div>
  			</div>
       	</nav>

      </header>

	    <xsl:if test="$current-page != 'home'">
	      <div id="banner">
	        <div class="container py-5 text-white">
	          <h1 class="text-shadow"><xsl:value-of select="$title"/></h1>
	        </div>
	      </div>
	    </xsl:if>

	  <xsl:apply-templates/>

      <footer class="bg-dark py-5">

        <div class="container d-flex flex-column flex-md-row justify-content-between py-5">
          <p class="text-muted">
            <xsl:text>&#169; </xsl:text>
            <xsl:call-template name="copyright">
              <xsl:with-param name="start" select="1873" />
            </xsl:call-template>
            <xsl:text> </xsl:text>
            <xsl:value-of select="$website-name"/>
            <xsl:text> &#183; </xsl:text>
            <a href="{$root}/{$language}/seco/contact">
              	<xsl:call-template name="dictionary">
			  		<xsl:with-param name="key" select="'contact'"/>
				</xsl:call-template>
            </a>
            <xsl:text> &#183; </xsl:text>
            <a href="{$root}/{$language}/seco/imprint">
              	<xsl:call-template name="dictionary">
        			<xsl:with-param name="key" select="'imprint'"/>
        		</xsl:call-template>
            </a>
            <xsl:text> &#183; </xsl:text>
            <a href="https://www.linkedin.com/company/5087572/" target="_blank"><i class="fab fa-linkedin"></i> LinkedIn</a>
            <xsl:if test="$is-logged-in">
              <xsl:text> &#183; </xsl:text>
              <a href="{$root}/symphony">Admin</a>
  					  <xsl:if test="$is-developer">
                <xsl:text> &#183; </xsl:text>
                <a href="?debug">Debug</a>
              </xsl:if>
            </xsl:if>
          </p>
          <p>
	          <a href="#">
			  	<i class="fas fa-arrow-square-up fa-3x text-primary"></i>
	          </a>
          </p>
        </div>

      </footer>

      <script src="https://code.jquery.com/jquery-3.3.1.min.js" integrity="sha256-FgpCb/KJQlLNfOu91ta32o/NMZxltwRo8QtmkMRdAu8=" crossorigin="anonymous"></script>
      <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.0/umd/popper.min.js" integrity="sha384-cs/chFZiN24E4KMATLdqdvsezGxaGsi4hLGOzlXwp5UZB1LY//20VyM2taTB4QvJ" crossorigin="anonymous"></script>
      <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.0/js/bootstrap.min.js" integrity="sha384-uefMccjFJAIv6A+rW+L4AHf99KvxDjWSu1z9VI8SKNVmz4sk7buKt/6v9KI65qnm" crossorigin="anonymous"></script>
      <script src="{$workspace}/js/functions.js"></script>

      <div id="cookie-banner" role="dialog" aria-live="polite" aria-label="Cookie-Einstellungen" style="display:none;">
        <div id="cookie-banner-inner">
          <p id="cookie-banner-text">
            <xsl:choose>
              <xsl:when test="$language = 'de'">
                Diese Website verwendet Google Analytics, um die Nutzung der Website zu analysieren. Darf sie daf&#252;r Cookies setzen?
              </xsl:when>
              <xsl:otherwise>
                This website uses Google Analytics to analyse website usage. May it set cookies for this purpose?
              </xsl:otherwise>
            </xsl:choose>
            <a id="cookie-banner-more-link" href="{$root}/{$language}/seco/imprint">
              <xsl:choose>
                <xsl:when test="$language = 'de'">Mehr erfahren</xsl:when>
                <xsl:otherwise>Learn more</xsl:otherwise>
              </xsl:choose>
            </a>
          </p>
          <div id="cookie-banner-buttons">
            <button id="cookie-accept" type="button">
              <xsl:choose>
                <xsl:when test="$language = 'de'">Akzeptieren</xsl:when>
                <xsl:otherwise>Accept</xsl:otherwise>
              </xsl:choose>
            </button>
            <button id="cookie-decline" type="button">
              <xsl:choose>
                <xsl:when test="$language = 'de'">Ablehnen</xsl:when>
                <xsl:otherwise>Decline</xsl:otherwise>
              </xsl:choose>
            </button>
          </div>
        </div>
      </div>

      <script>
        <![CDATA[
          window.dataLayer = window.dataLayer || [];
          function gtag(){dataLayer.push(arguments);}
          gtag('consent', 'default', {
            'analytics_storage': 'denied'
          });
        ]]>
      </script>
      <script async="true" src="https://www.googletagmanager.com/gtag/js?id=G-56LXM70H7D"></script>
      <script>
        <![CDATA[
          gtag('js', new Date());
          gtag('config', 'G-56LXM70H7D');
        ]]>
      </script>

    </body>

	</html>

</xsl:template>

</xsl:stylesheet>
