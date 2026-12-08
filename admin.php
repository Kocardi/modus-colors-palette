<?php
defined('PHPWG_ROOT_PATH') or die('Hacking attempt!');

global $template, $page, $conf;

load_language('plugin.lang', PMODUS_PATH);

$default_colors = array(
  'bg_body'         => '#ffffff',
  'text_body'       => '#333333',
  'text_link'       => '#0055aa',
  'text_link_hover' => '#ff6600',
  'text_album_count' => '#777777',
  'bg_header'       => '#222222',
  'text_header'     => '#ffffff',
  'bg_menubar'      => '#333333',
  'text_menubar'    => '#eeeeee',
  'bg_dropdown'     => '#2a2a2a',
  'text_dropdown'   => '#ffffff',
  'bg_search'       => '#ffffff',
  'text_search'     => '#333333',
  'bg_toolbar'      => '#222222',
  'text_toolbar'    => '#ffffff',
  'bg_image_info'   => '#f5f5f5',
  'text_image_info' => '#333333',
  'bg_comments'     => '#f9f9f9',
  'text_comments'   => '#333333',
);

function pmodus_sanitize_hex($color, $fallback) {
  if (preg_match('/^#[a-f0-9]{6}$/i', trim($color))) {
    return strtolower(trim($color));
  }
  return $fallback;
}

if (isset($_POST['submit_pmodus'])) {
  check_pwg_token();

  $new_conf = array();
  foreach ($default_colors as $key => $default_val) {
    $submitted = isset($_POST[$key]) ? $_POST[$key] : $default_val;
    $new_conf[$key] = pmodus_sanitize_hex($submitted, $default_val);
  }

  conf_update_param('modus_colors_palette', $new_conf, true);
  $conf['modus_colors_palette'] = $new_conf;
  $page['infos'][] = l10n('Paramètres enregistrés avec succès.');
}

if (isset($_POST['reset_pmodus'])) {
  check_pwg_token();

  conf_update_param('modus_colors_palette', $default_colors, true);
  $conf['modus_colors_palette'] = $default_colors;
  $page['infos'][] = l10n('Les couleurs par défaut ont été restaurées.');
}

$current_conf = is_array($conf['modus_colors_palette'])
  ? array_merge($default_colors, $conf['modus_colors_palette'])
  : $default_colors;

$query = '
SELECT theme
  FROM ' . USER_INFOS_TABLE . '
  WHERE user_id = ' . $conf['guest_id'] . '
;';
$result = pwg_query($query);
$guest_theme = pwg_db_fetch_assoc($result);
$is_modus = (isset($guest_theme['theme']) && $guest_theme['theme'] === 'modus');

$template->assign(array(
  'PMODUS_CONF' => $current_conf,
  'PWG_TOKEN'   => get_pwg_token(),
  'IS_MODUS'    => $is_modus,
));

$template->set_filename('pmodus_admin', realpath(PMODUS_PATH . 'template/admin.tpl'));
$template->assign_var_from_handle('ADMIN_CONTENT', 'pmodus_admin');
