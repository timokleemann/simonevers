<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template name="messages">

	<form id="contact" class="pb-4" method="post" action="{$current-url}/" enctype="multipart/form-data">
		
		<xsl:choose>
			
			<xsl:when test="events/contact[@result = 'success']">
				<p class="alert alert-success">
					<xsl:call-template name="dictionary">
						<xsl:with-param name="key" select="'message-sent'"/>
		    			</xsl:call-template>
				</p>
			</xsl:when>
    		
    		<xsl:otherwise>
	    		
	    			<xsl:if test="events/contact[@result = 'error']">
					<p class="alert alert-danger">
    						<xsl:call-template name="dictionary">
							<xsl:with-param name="key" select="'message-error'"/>
		    				</xsl:call-template>
    					</p>
    				</xsl:if>

				<div class="form-row">
		
					<div class="form-group col-md-6">
						<label for="name">Name</label>
						<input name="fields[name]" type="text" class="form-control bg-light" id="name" value="{events/contact/post-values/name}" required="required"/>
					</div>
					
					<div class="form-group col-md-6">
						<label for="email">
							<xsl:call-template name="dictionary">
		      			<xsl:with-param name="key" select="'email'"/>
		    			</xsl:call-template>
						</label>
						<input name="fields[email]" type="text" class="form-control bg-light" id="email" value="{events/contact/post-values/email}" required="required"/>
					</div>
		
				</div>
		
				<div class="form-row">
		
					<div class="form-group col-md-6">
						<label for="company">
							<xsl:call-template name="dictionary">
		      			<xsl:with-param name="key" select="'company'"/>
		    			</xsl:call-template>
						</label>
						<input name="fields[company]" type="text" class="form-control bg-light" id="company" value="{events/contact/post-values/company}"/>
					</div>
		
					<div class="form-group col-md-6">
						<label for="telephone">
							<xsl:call-template name="dictionary">
		      			<xsl:with-param name="key" select="'telephone'"/>
		    			</xsl:call-template>
						</label>
						<input name="fields[telephone]" type="text" class="form-control bg-light" id="telephone" value="{events/contact/post-values/telephone}"/>
					</div>
					
				</div>
				
				<div class="form-row">
		
					<div class="form-group col-md-6">
						<label for="country">
						<xsl:call-template name="dictionary">
							<xsl:with-param name="key" select="'country'"/>
		    			</xsl:call-template>
						</label>
						<input name="fields[country]" type="text" class="form-control bg-light" id="country" value="{events/contact/post-values/country}"/>
					</div>
					
					<div class="form-group col-md-6">
						<label for="country">
							<xsl:call-template name="dictionary">
								<xsl:with-param name="key" select="'contact-person'"/>
			    			</xsl:call-template>
						</label>
						<select name="fields[member]" class="form-control" id="member">
							<option value="">----</option>
							<xsl:choose>
								<xsl:when test="$root-page = 'seco'">
									<xsl:apply-templates select="/data/form-subjects"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:apply-templates select="/data/contact-persons"/>
								</xsl:otherwise>		
							</xsl:choose>
						</select>
					</div>
		
				</div>
		
				<div class="form-group">
					<label for="message">
						<xsl:call-template name="dictionary">
							<xsl:with-param name="key" select="'message'"/>
						</xsl:call-template>
					</label>
					<textarea name="fields[message]" class="form-control bg-light" id="message" rows="10" required="required">
						<xsl:value-of select="events/contact/post-values/message"/> 
					</textarea>
				</div>
				
				<div class="form-row">
		
					<div class="form-group col-md-12">
						<label for="security-question">
							<xsl:call-template name="dictionary">
								<xsl:with-param name="key" select="'security-question'"/>
		    					</xsl:call-template>
						</label>
						<input name="fields[security-question]" type="text" class="form-control bg-light" id="security-question" value="{events/contact/post-values/security-question}"/>
					</div>
					
				</div>
		
				<button name="action[contact]" type="submit" class="btn btn-primary">
					<xsl:call-template name="dictionary">
						<xsl:with-param name="key" select="'send'"/>
					</xsl:call-template>
				</button>
		
				<input name="send-email[recipient]" value="contact" type="hidden" />
				<input name="send-email[sender-email]" value="fields[email]" type="hidden" />
				<input name="send-email[sender-name]" value="fields[name]" type="hidden" />
				<input name="send-email[reply-to-email]" value="fields[email]" type="hidden" />
				<input name="send-email[reply-to-name]" value="fields[name]" type="hidden" />
				<input name="send-email[subject]" value="Message from SECO website" type="hidden" />
				<input name="send-email[body]" value="fields[name, company, email, telephone, country, message, member]" type="hidden" />
				
    		</xsl:otherwise>
    		
		</xsl:choose>

	</form>

</xsl:template>

<xsl:template match="/data/contact-persons">
	<xsl:for-each select="entry">
		<xsl:variable name="name" select="concat(first-name, ' ', last-name)"/>
    	<option value="{$name}">
        	<xsl:value-of select="$name"/>
    	</option>
  	</xsl:for-each>
</xsl:template>

<xsl:template match="/data/form-subjects">
	<xsl:for-each select="entry">
    	<option value="{title-en}">
        	<xsl:value-of select="title[@lang = $language]"/>
    	</option>
  	</xsl:for-each>
</xsl:template>

</xsl:stylesheet>
