<?php
/*
Plugin Name: Modus Colors Palette
Version: 1.5.0
Description: Customize the colors of the Modus theme directly from the Piwigo administration panel, without editing CSS files.
Plugin URI: http://piwigo.org
Author: eric KERIVEL et Gemini
Has Settings: true
*/

defined('PHPWG_ROOT_PATH') or die('Hacking attempt!');

define('PMODUS_ID', basename(dirname(__FILE__)));
define('PMODUS_PATH', PHPWG_PLUGINS_PATH . PMODUS_ID . '/');
define('PMODUS_ADMIN', get_root_url() . 'admin.php?page=plugin-' . PMODUS_ID);

global $conf;
if (isset($conf['modus_colors_palette'])) {
  $conf['modus_colors_palette'] = safe_unserialize($conf['modus_colors_palette']);
}

add_event_handler('get_admin_plugin_menu_links', 'pmodus_admin_menu');
function pmodus_admin_menu($menu) {
  load_language('plugin.lang', PMODUS_PATH);
  $menu[] = array(
    'NAME' => l10n('Personnalisation thème Modus'),
    'URL'  => PMODUS_ADMIN,
  );
  return $menu;
}

add_event_handler('loc_end_page_header', 'pmodus_inject_css');
function pmodus_inject_css() {
  global $conf, $template, $user;

  if ((isset($user['theme']) && $user['theme'] !== 'modus') || empty($conf['modus_colors_palette'])) {
    return;
  }

  $cfg = $conf['modus_colors_palette'];
  $album_count   = isset($cfg['text_album_count']) ? $cfg['text_album_count'] : '#777777';
  $bg_info       = isset($cfg['bg_image_info']) ? $cfg['bg_image_info'] : '#f5f5f5';
  $text_info     = isset($cfg['text_image_info']) ? $cfg['text_image_info'] : '#333333';
  $bg_toolbar    = isset($cfg['bg_toolbar']) ? $cfg['bg_toolbar'] : '#222222';
  $text_toolbar  = isset($cfg['text_toolbar']) ? $cfg['text_toolbar'] : '#ffffff';
  $bg_search     = isset($cfg['bg_search']) ? $cfg['bg_search'] : '#ffffff';
  $text_search   = isset($cfg['text_search']) ? $cfg['text_search'] : '#333333';
  $bg_dropdown   = isset($cfg['bg_dropdown']) ? $cfg['bg_dropdown'] : '#2a2a2a';
  $text_dropdown = isset($cfg['text_dropdown']) ? $cfg['text_dropdown'] : '#ffffff';
  $bg_comments   = isset($cfg['bg_comments']) ? $cfg['bg_comments'] : '#f9f9f9';
  $text_comments = isset($cfg['text_comments']) ? $cfg['text_comments'] : '#333333';

  $css = '<style id="personnalisation-modus-css">
    html, body, #the_page, #content, #copyright, footer, .footer {
      background-color: ' . htmlspecialchars($cfg['bg_body']) . ' !important;
      color: ' . htmlspecialchars($cfg['text_body']) . ' !important;
    }
    #copyright {
      border-top: none !important;
      padding: 15px 0 !important;
    }
    a, a:visited, #copyright a {
      color: ' . htmlspecialchars($cfg['text_link']) . ' !important;
    }
    a:hover, #copyright a:hover {
      color: ' . htmlspecialchars($cfg['text_link_hover']) . ' !important;
    }
          /* Compteur de photos dans les albums */
    .albSymbol, .albLegendRight, .menuInfoCat, .menuInfoCatByChild, #menubar dd .menuInfoCat, #menubar dd .menuInfoCatByChild {
      color: ' . htmlspecialchars($album_count) . ' !important;
    }

    .titrePage {
      background-color: ' . htmlspecialchars($cfg['bg_header']) . ' !important;
      background-image: none !important;
      color: ' . htmlspecialchars($cfg['text_header']) . ' !important;
    }
    .titrePage a {
      color: ' . htmlspecialchars($cfg['text_header']) . ' !important;
    }
    /* Barre de menu principale */
    #menubar {
      background-color: ' . htmlspecialchars($cfg['bg_menubar']) . ' !important;
      color: ' . htmlspecialchars($cfg['text_menubar']) . ' !important;
    }
    #menubar dt, #menubar dt a, #menubar > dl > dt > a {
      color: ' . htmlspecialchars($cfg['text_menubar']) . ' !important;
    }
    /* Menus déroulants de la barre de menu */
    #menubar dd, #menubar dl dd, .switchBox, #menubar ul.menu-dropdown, #menubar .menu {
      background-color: ' . htmlspecialchars($bg_dropdown) . ' !important;
      color: ' . htmlspecialchars($text_dropdown) . ' !important;
      border: 1px solid rgba(128,128,128,0.3) !important;
    }
    #menubar dd a, #menubar dd li, #menubar dd label, .switchBox a {
      color: ' . htmlspecialchars($text_dropdown) . ' !important;
    }
    #menubar dd a:hover, .switchBox a:hover {
      color: ' . htmlspecialchars($cfg['text_link_hover']) . ' !important;
    }
    /* Barre de recherche */
    #qsearchInput, #quicksearch input[type="text"], #quicksearch input[type="search"], input[name="search"] {
      background-color: ' . htmlspecialchars($bg_search) . ' !important;
      color: ' . htmlspecialchars($text_search) . ' !important;
      border: 1px solid rgba(128,128,128,0.4) !important;
    }
    #qsearchInput::placeholder, input[name="search"]::placeholder {
      color: ' . htmlspecialchars($text_search) . ' !important;
      opacity: 0.7 !important;
    }
    /* Cadre informations image */
    #imageInfos, .imageInfoTable, #info-content, .imageInfo {
      background-color: ' . htmlspecialchars($bg_info) . ' !important;
      color: ' . htmlspecialchars($text_info) . ' !important;
    }
    #imageInfos dt, #imageInfos dd, #imageInfos h3, .imageInfoTable dt, .imageInfoTable dd {
      color: ' . htmlspecialchars($text_info) . ' !important;
    }
    /* Barre d\'outils image */
    #imageToolBar, .imageToolBar {
      background-color: ' . htmlspecialchars($bg_toolbar) . ' !important;
      background-image: none !important;
      color: ' . htmlspecialchars($text_toolbar) . ' !important;
    }
    #imageToolBar a, #imageToolBar .pwg-icon, #imageToolBar .actionButtons a {
      color: ' . htmlspecialchars($text_toolbar) . ' !important;
    }
    /* Commentaires */
    #comments, #commentAdd, .commentElement, ul.commentsList li, #comments blockquote {
      background-color: ' . htmlspecialchars($bg_comments) . ' !important;
      color: ' . htmlspecialchars($text_comments) . ' !important;
    }
    #comments h3, #commentAdd label, .commentElement .author, .commentElement .date, .commentElement blockquote {
      color: ' . htmlspecialchars($text_comments) . ' !important;
    }
    #commentAdd textarea, #commentAdd input[type="text"] {
      background-color: ' . htmlspecialchars($bg_comments) . ' !important;
      color: ' . htmlspecialchars($text_comments) . ' !important;
      border: 1px solid rgba(128,128,128,0.4) !important;
    }
  </style>';

  $template->append('head_elements', $css);
}