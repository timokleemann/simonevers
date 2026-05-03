<?php

class eventcontact extends SectionEvent
{
    public $ROOTELEMENT = 'contact';

    public $eParamFILTERS = array(
        'send-email'
    );

    public static function about()
    {
        return array(
            'name' => 'Contact',
            'author' => array(
                'name' => 'Timo Kleemann',
                'website' => 'http://seco.designbits.de',
                'email' => 'admin@designbits.de'),
            'version' => 'Symphony 2.7.7',
            'release-date' => '2018-12-03T18:07:38+00:00',
            'trigger-condition' => 'action[contact]'
        );
    }

    public static function getSource()
    {
        return '5';
    }

    public static function allowEditorToParse()
    {
        return true;
    }

    public static function documentation()
    {
        return '
                <h3>Success and Failure XML Examples</h3>
                <p>When saved successfully, the following XML will be returned:</p>
                <pre class="XML"><code>&lt;contact result="success" type="create | edit">
    &lt;message>Entry [created | edited] successfully.&lt;/message>
&lt;/contact></code></pre>
                <p>When an error occurs during saving, due to either missing or invalid fields, the following XML will be returned.</p>
                <pre class="XML"><code>&lt;contact result="error">
    &lt;message>Entry encountered errors when saving.&lt;/message>
    &lt;field-name type="invalid | missing" />
...&lt;/contact></code></pre>
                <p>The following is an example of what is returned if any options return an error:</p>
                <pre class="XML"><code>&lt;contact result="error">
    &lt;message>Entry encountered errors when saving.&lt;/message>
    &lt;filter name="admin-only" status="failed" />
    &lt;filter name="send-email" status="failed">Recipient not found&lt;/filter>
...&lt;/contact></code></pre>
                <h3>Example Front-end Form Markup</h3>
                <p>This is an example of the form markup you can use on your frontend:</p>
                <pre class="XML"><code>&lt;form method="post" action="{$current-url}/" enctype="multipart/form-data">
    &lt;input name="MAX_FILE_SIZE" type="hidden" value="5242880" />
    &lt;label>Name
        &lt;input name="fields[name]" type="text" />
    &lt;/label>
    &lt;label>Email
        &lt;input name="fields[email]" type="text" />
    &lt;/label>
    &lt;label>Telephone
        &lt;input name="fields[telephone]" type="text" />
    &lt;/label>
    &lt;label>Company
        &lt;input name="fields[company]" type="text" />
    &lt;/label>
    &lt;label>Country
        &lt;input name="fields[country]" type="text" />
    &lt;/label>
    &lt;label>Message
        &lt;textarea name="fields[message]" rows="15" cols="50">&lt;/textarea>
    &lt;/label>
    &lt;label>Date
        &lt;input name="fields[date]" type="text" />
    &lt;/label>
    &lt;label>Member
        &lt;input name="fields[member]" type="text" />
    &lt;/label>
    &lt;input name="action[contact]" type="submit" value="Submit" />
&lt;/form></code></pre>
                <p>To edit an existing entry, include the entry ID value of the entry in the form. This is best as a hidden field like so:</p>
                <pre class="XML"><code>&lt;input name="id" type="hidden" value="23" /></code></pre>
                <p>To redirect to a different location upon a successful save, include the redirect location in the form. This is best as a hidden field like so, where the value is the URL to redirect to:</p>
                <pre class="XML"><code>&lt;input name="redirect" type="hidden" value="http://seco.designbits.de/success/" /></code></pre>
                <h3>Send Notification Email</h3>
                <p>Upon the event successfully saving the entry, this option takes input from the form and send an email to the desired recipient. <strong>It currently does not work with ‘Allow Multiple’</strong>. The following are the recognised fields:</p>
                <pre class="XML"><code>send-email[sender-email] // Optional
send-email[sender-name] // Optional
send-email[reply-to-email] // Optional
send-email[reply-to-name] // Optional
send-email[subject]
send-email[body]
send-email[recipient] // list of comma-separated author usernames.</code></pre>
                <p>All of these fields can be set dynamically using the exact field name of another field in the form as shown below in the example form:</p>
                <pre class="XML"><code>&lt;form action="" method="post">
&lt;fieldset>
&lt;label>Name &lt;input type="text" name="fields[author]" value="" />&lt;/label>
&lt;label>Email &lt;input type="text" name="fields[email]" value="" />&lt;/label>
&lt;label>Message &lt;textarea name="fields[message]" rows="5" cols="21">&lt;/textarea>&lt;/label>
&lt;input name="send-email[sender-email]" value="fields[email]" type="hidden" />
&lt;input name="send-email[sender-name]" value="fields[author]" type="hidden" />
&lt;input name="send-email[reply-to-email]" value="fields[email]" type="hidden" />
&lt;input name="send-email[reply-to-name]" value="fields[author]" type="hidden" />
&lt;input name="send-email[subject]" value="You are being contacted" type="hidden" />
&lt;input name="send-email[body]" value="fields[message]" type="hidden" />
&lt;input name="send-email[recipient]" value="fred" type="hidden" />
&lt;input id="submit" type="submit" name="action[save-contact-form]" value="Send" />
&lt;/fieldset>
&lt;/form></code></pre>';
    }

    public function load()
    {
        if (isset($_POST['action']['contact'])) {
            return $this->__trigger();
        }
    }

}
