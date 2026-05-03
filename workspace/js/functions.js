if (typeof jQuery != 'undefined') {
  (function ($) {
    jQuery.fn.replacemail = function (options) {
      // Default: <EL class="email">info [AT] this domain</EL>

      // OPTIONS:
      var defaults = {
        atSymbol: " [AT] ", // Used to hide an email address in plain text
        altDomain: null, // An alternative domain: e.g. myothersite.com. If not used, current domain is used
        className: "email" // Extra classname added to created email links
      },
        options = $.extend(defaults, options);

      return this.each(function () {
        var textmail = $(this);
        var text1 = textmail.text().toLowerCase();
        var at = options.atSymbol.toLowerCase();
        if (text1.indexOf(at) > 0) {
          var pre_at = text1.substring(0, text1.indexOf(at)).replace(/^\s+|\s+$/g, ""); // Remove whitespace
          var post_at = text1.substring(text1.length, (text1.indexOf(at) + at.length)).replace(/^\s+|\s+$/g, "");
          var domain = (window.location.domain != undefined) ? window.location.domain : post_at;
          var chosen_domain = (options.altDomain) ? options.altDomain : domain;
          var address = pre_at + "&#64;" + chosen_domain;
          var link = "<a href='mailto:" + address + "' class='" + options.className + "'>" + address + "</a>";
          textmail.replaceWith(link);
        }
      });
    };
  })(jQuery);
}

$(document).ready(function () {

  $('.email').replacemail({});

  // --- Cookie Banner ---

  var COOKIE_NAME = 'seco_analytics_consent';
  var COOKIE_DAYS = 365;

  function setCookie(name, value, days) {
    var expires = '';
    if (days) {
      var date = new Date();
      date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000));
      expires = '; expires=' + date.toUTCString();
    }
    document.cookie = name + '=' + value + expires + '; path=/; SameSite=Lax';
  }

  function getCookie(name) {
    var nameEQ = name + '=';
    var parts = document.cookie.split(';');
    for (var i = 0; i < parts.length; i++) {
      var part = parts[i];
      while (part.charAt(0) === ' ') { part = part.substring(1); }
      if (part.indexOf(nameEQ) === 0) {
        return part.substring(nameEQ.length);
      }
    }
    return null;
  }

  function enableAnalytics() {
    if (typeof gtag === 'function') {
      gtag('consent', 'update', { 'analytics_storage': 'granted' });
    }
  }

  function disableAnalytics() {
    if (typeof gtag === 'function') {
      gtag('consent', 'update', { 'analytics_storage': 'denied' });
    }
  }

  var consent = getCookie(COOKIE_NAME);

  if (consent === 'granted') {
    enableAnalytics();
  } else if (consent === null) {
    // No decision yet – show the banner
    $('#cookie-banner').fadeIn(300);
  }
  // consent === 'denied': do nothing, GA stays blocked

  $('#cookie-accept').on('click', function () {
    setCookie(COOKIE_NAME, 'granted', COOKIE_DAYS);
    enableAnalytics();
    $('#cookie-banner').fadeOut(200);
  });

  $('#cookie-decline').on('click', function () {
    setCookie(COOKIE_NAME, 'denied', COOKIE_DAYS);
    disableAnalytics();
    $('#cookie-banner').fadeOut(200);
  });

})
