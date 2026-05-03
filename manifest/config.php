<?php
    $settings = array(


        ###### ADMIN ######
        'admin' => array(
            'max_upload_size' => '5242880',
            'upload_blacklist' => '/\\.(?:php[34567s]?|phtml)$/i',
        ),
        ########


        ###### SYMPHONY ######
        'symphony' => array(
            'admin-path' => 'symphony',
            'pagination_maximum_rows' => '20',
            'association_maximum_rows' => '5',
            'lang' => 'en',
            'pages_table_nest_children' => 'no',
            'version' => '2.7.7',
            'cookie_prefix' => 'sym-',
            'session_gc_divisor' => '10',
            'cell_truncation_length' => '75',
            'enable_xsrf' => 'yes',
            'error_reporting_all' => 'no',
        ),
        ########


        ###### LOG ######
        'log' => array(
            'archive' => '1',
            'maxsize' => '102400',
            'filter' => 24575,
        ),
        ########


        ###### DATABASE ######
        'database' => array(
            'host' => 'localhost',
            'port' => '3306',
            'user' => 'd02bd441',
            'password' => 's53Jk94n',
            'db' => 'd02bd441',
            'tbl_prefix' => 'sym_',
            'query_caching' => 'on',
            'query_logging' => 'on',
        ),
        ########


        ###### PUBLIC ######
        'public' => array(
            'display_event_xml_in_source' => 'no',
        ),
        ########


        ###### GENERAL ######
        'general' => array(
            'sitename' => 'Simon, Evers & Co. GmbH',
            'useragent' => 'Symphony/2.7.7',
        ),
        ########


        ###### FILE ######
        'file' => array(
            'write_mode' => '755',
        ),
        ########


        ###### DIRECTORY ######
        'directory' => array(
            'write_mode' => '0755',
        ),
        ########


        ###### REGION ######
        'region' => array(
            'time_format' => 'g:i a',
            'date_format' => 'm/d/Y',
            'datetime_separator' => ' ',
            'timezone' => 'Europe/Berlin',
        ),
        ########


        ###### CACHE_DRIVER ######
        'cache_driver' => array(
            'default' => 'database',
        ),
        ########


        ###### IMAGE ######
        'image' => array(
            'cache' => '1',
            'quality' => '90',
            'allow_origin' => null,
            'disable_regular_rules' => 'no',
            'disable_upscaling' => 'no',
            'disable_proxy_transform' => 'no',
        ),
        ########


        ###### MAINTENANCE_MODE ######
        'maintenance_mode' => array(
            'enabled' => 'no',
            'ip_whitelist' => null,
            'useragent_whitelist' => null,
        ),
        ########


        ###### LANG-GERMAN-STORAGE ######
        'lang-german-storage' => array(
            'date_format' => 'm/d/Y',
            'time_format' => 'g:i a',
            'datetime_separator' => ' ',
        ),
        ########


        ###### EMAIL ######
        'email' => array(
            'default_gateway' => 'smtp',
        ),
        ########


        ###### EMAIL_SENDMAIL ######
        'email_sendmail' => array(
            'from_name' => null,
            'from_address' => null,
        ),
        ########


        ###### EMAIL_SMTP ######
        'email_smtp' => array(
            'helo_hostname' => 'dd40014.kasserver.com',
            'from_name' => null,
            'from_address' => 'smtpversand@simonevers.com',
            'host' => 'w009f46f.kasserver.com',
            'port' => '587',
            'secure' => 'tls',
            'auth' => '1',
            'username' => 'seco@designbits.de',
            'password' => '8PVTufR4',
        ),
        ########


        ###### MULTILINGUAL ######
        'multilingual' => array(
            'languages' => 'en, de',
            'regions' => null,
            'htaccess' => 'yes',
            'domains' => null,
            'redirect_mode' => '0',
            'redirect_region' => '0',
            'redirect_method' => '0',
            'debug' => 'no',
            'cookie_disable' => 'no',
        ),
        ########


        ###### SORTING ######
        'sorting' => array(
            'section_languages_sortby' => '12',
            'section_languages_order' => 'asc',
            'section_navigation_sortby' => '6',
            'section_navigation_order' => 'asc',
            'section_services_sortby' => '70',
            'section_services_order' => 'asc',
            'section_subsidiaries_sortby' => '29',
            'section_subsidiaries_order' => 'asc',
            'section_teasers_sortby' => '99',
            'section_teasers_order' => 'asc',
            'section_units_sortby' => '9',
            'section_units_order' => 'asc',
            'section_team_sortby' => '106',
            'section_team_order' => 'asc',
            'section_product-groups_sortby' => '45',
            'section_product-groups_order' => 'asc',
            'section_eras_sortby' => '33',
            'section_eras_order' => 'asc',
            'section_technologies_sortby' => '61',
            'section_technologies_order' => 'asc',
            'section_value-chain-items_sortby' => '129',
            'section_value-chain-items_order' => 'asc',
            'section_pages_sortby' => '75',
            'section_pages_order' => 'desc',
            'section_form-subjects_sortby' => '133',
            'section_form-subjects_order' => 'asc',
            'section_messages_sortby' => '24',
            'section_messages_order' => 'desc',
            'section_years_sortby' => '34',
            'section_years_order' => 'asc',
        ),
        ########


        ###### DOCUMENTATION ######
        'documentation' => array(
            'button-text' => null,
            'text-formatter' => 'none',
        ),
        ########
    );
