<?php
defined('PHPWG_ROOT_PATH') or die('Hacking attempt!');

class modus_colors_palette_maintain extends PluginMaintain {
  private $default_conf = array(
    'bg_body'         => '#ffffff',
    'text_body'       => '#333333',
    'text_link'       => '#0055aa',
    'text_link_hover' => '#ff6600',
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

  public function install($plugin_version, &$errors = array()) {
    global $conf;

    if (empty($conf['modus_colors_palette'])) {
      conf_update_param('modus_colors_palette', $this->default_conf, true);
    } else {
      $old_conf = safe_unserialize($conf['modus_colors_palette']);
      $new_conf = array_merge($this->default_conf, $old_conf);
      conf_update_param('modus_colors_palette', $new_conf, true);
    }
  }

  public function activate($plugin_version, &$errors = array()) {}

  public function deactivate() {}

  public function update($old_version, $new_version, &$errors = array()) {
    $this->install($new_version, $errors);
  }

  public function uninstall() {
    conf_delete_param('modus_colors_palette');
  }
}