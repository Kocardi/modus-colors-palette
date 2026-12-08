<div class="titrePage">
  <h2>{'Personnalisation thème Modus'|translate}</h2>
</div>

{if !$IS_MODUS}
<div class="warnings">
  <ul>
    <li>{'Attention : le thème Modus ne semble pas être le thème par défaut actif actuellement.'|translate}</li>
  </ul>
</div>
{/if}

{literal}
<style>
  .pmodus-layout { display: flex; flex-wrap: wrap; gap: 24px; align-items: flex-start; }
  .pmodus-form-col { flex: 1 1 440px; }
  .pmodus-form-col fieldset ul { list-style: none; padding: 0; margin: 0; }
  .pmodus-form-col fieldset li { display: flex; align-items: center; margin-bottom: 10px; }
  .pmodus-form-col fieldset li label { width: 270px !important; flex-shrink: 0; margin-right: 12px; display: inline-block; }
  .pmodus-form-col fieldset li input[type="color"] { width: 44px; height: 28px; padding: 1px 2px; cursor: pointer; flex-shrink: 0; border: 1px solid #bbb; border-radius: 3px; }
  .pmodus-right-col { flex: 1 1 380px; position: sticky; top: 20px; display: flex; flex-direction: column; gap: 16px; }
  .pmodus-preview-wrapper { border: 1px solid #ccc; border-radius: 6px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
  .pmodus-preview-label { background: #f0f0f0; color: #333; padding: 8px 12px; font-weight: bold; border-bottom: 1px solid #ccc; font-size: 13px; }
  #pmodus-preview-body { padding: 16px; min-height: 340px; transition: background-color 0.1s, color 0.1s; }
  #pmodus-preview-header { padding: 10px 15px; margin-bottom: 8px; border-radius: 3px; font-size: 16px; font-weight: bold; display: flex; justify-content: space-between; align-items: center; }
  #pmodus-preview-search { padding: 4px 8px; border-radius: 3px; font-size: 12px; border: 1px solid rgba(128,128,128,0.4); width: 120px; }
  #pmodus-preview-toolbar { padding: 6px 12px; margin-bottom: 12px; border-radius: 3px; font-size: 12px; display: flex; justify-content: space-between; }
  .pmodus-preview-main { display: flex; gap: 15px; }
  #pmodus-preview-menubar { width: 140px; padding: 8px; border-radius: 3px; font-size: 13px; }
  #pmodus-preview-dropdown { margin-top: 8px; padding: 8px; border-radius: 3px; border: 1px solid rgba(128,128,128,0.3); font-size: 12px; }
  #pmodus-preview-dropdown ul { list-style: none; padding: 0; margin: 4px 0 0 0; }
  #pmodus-preview-dropdown li { margin-bottom: 4px; }
  .pmodus-preview-content { flex: 1; }
  .pmodus-preview-thumbs { display: flex; gap: 8px; margin-top: 10px; }
  .pmodus-thumb { width: 65px; height: 45px; background: rgba(128,128,128,0.25); border: 1px solid rgba(128,128,128,0.4); display: flex; align-items: center; justify-content: center; font-size: 11px; border-radius: 2px; }
  #pmodus-preview-info, #pmodus-preview-comments { margin-top: 10px; padding: 8px 12px; border-radius: 3px; font-size: 12px; border: 1px solid rgba(128,128,128,0.2); }
  .pmodus-hex-code { font-family: monospace; margin-left: 10px; color: #666; }
  .pmodus-actions-box { text-align: center; padding: 10px; background: #f8f8f8; border: 1px solid #ddd; border-radius: 6px; }
</style>
{/literal}

<form method="post" action="" class="properties">
  <input type="hidden" name="pwg_token" value="{$PWG_TOKEN}">

  <div class="pmodus-layout">
    <div class="pmodus-form-col">
      <fieldset>
        <legend>{'Couleurs générales de la page'|translate}</legend>
        <ul>
          <li>
            <label for="bg_body"><strong>{'Fond général de la galerie'|translate}</strong></label>
            <input type="color" id="bg_body" name="bg_body" value="{$PMODUS_CONF.bg_body}">
            <span class="pmodus-hex-code" id="val_bg_body">{$PMODUS_CONF.bg_body}</span>
          </li>
          <li>
            <label for="text_body"><strong>{'Couleur du texte principal'|translate}</strong></label>
            <input type="color" id="text_body" name="text_body" value="{$PMODUS_CONF.text_body}">
            <span class="pmodus-hex-code" id="val_text_body">{$PMODUS_CONF.text_body}</span>
          </li>
          <li>
            <label for="text_link"><strong>{'Couleur des liens'|translate}</strong></label>
            <input type="color" id="text_link" name="text_link" value="{$PMODUS_CONF.text_link}">
            <span class="pmodus-hex-code" id="val_text_link">{$PMODUS_CONF.text_link}</span>
          </li>
          <li>
            <label for="text_link_hover"><strong>{'Couleur des liens au survol'|translate}</strong></label>
            <input type="color" id="text_link_hover" name="text_link_hover" value="{$PMODUS_CONF.text_link_hover}">
            <span class="pmodus-hex-code" id="val_text_link_hover">{$PMODUS_CONF.text_link_hover}</span>
          </li>
                    <li>
            <label for="text_album_count"><strong>{'Couleur du nombre de photos (albums)'|translate}</strong></label>
            <input type="color" id="text_album_count" name="text_album_count" value="{$PMODUS_CONF.text_album_count}">
            <span class="pmodus-hex-code" id="val_text_album_count">{$PMODUS_CONF.text_album_count}</span>
          </li>

        </ul>
      </fieldset>

      <fieldset>
        <legend>{'En-tête, Menu et Barre de recherche'|translate}</legend>
        <ul>
          <li>
            <label for="bg_header"><strong>{'Fond du bandeau de titre (.titrePage)'|translate}</strong></label>
            <input type="color" id="bg_header" name="bg_header" value="{$PMODUS_CONF.bg_header}">
            <span class="pmodus-hex-code" id="val_bg_header">{$PMODUS_CONF.bg_header}</span>
          </li>
          <li>
            <label for="text_header"><strong>{'Texte du bandeau de titre'|translate}</strong></label>
            <input type="color" id="text_header" name="text_header" value="{$PMODUS_CONF.text_header}">
            <span class="pmodus-hex-code" id="val_text_header">{$PMODUS_CONF.text_header}</span>
          </li>
          <li>
            <label for="bg_menubar"><strong>{'Fond de la barre de menu (#menubar)'|translate}</strong></label>
            <input type="color" id="bg_menubar" name="bg_menubar" value="{$PMODUS_CONF.bg_menubar}">
            <span class="pmodus-hex-code" id="val_bg_menubar">{$PMODUS_CONF.bg_menubar}</span>
          </li>
          <li>
            <label for="text_menubar"><strong>{'Texte de la barre de menu'|translate}</strong></label>
            <input type="color" id="text_menubar" name="text_menubar" value="{$PMODUS_CONF.text_menubar}">
            <span class="pmodus-hex-code" id="val_text_menubar">{$PMODUS_CONF.text_menubar}</span>
          </li>
          <li>
            <label for="bg_dropdown"><strong>{'Fond du menu déroulant (#menubar dd)'|translate}</strong></label>
            <input type="color" id="bg_dropdown" name="bg_dropdown" value="{$PMODUS_CONF.bg_dropdown}">
            <span class="pmodus-hex-code" id="val_bg_dropdown">{$PMODUS_CONF.bg_dropdown}</span>
          </li>
          <li>
            <label for="text_dropdown"><strong>{'Texte du menu déroulant'|translate}</strong></label>
            <input type="color" id="text_dropdown" name="text_dropdown" value="{$PMODUS_CONF.text_dropdown}">
            <span class="pmodus-hex-code" id="val_text_dropdown">{$PMODUS_CONF.text_dropdown}</span>
          </li>
          <li>
            <label for="bg_search"><strong>{'Fond de la barre de recherche'|translate}</strong></label>
            <input type="color" id="bg_search" name="bg_search" value="{$PMODUS_CONF.bg_search}">
            <span class="pmodus-hex-code" id="val_bg_search">{$PMODUS_CONF.bg_search}</span>
          </li>
          <li>
            <label for="text_search"><strong>{'Texte de la barre de recherche'|translate}</strong></label>
            <input type="color" id="text_search" name="text_search" value="{$PMODUS_CONF.text_search}">
            <span class="pmodus-hex-code" id="val_text_search">{$PMODUS_CONF.text_search}</span>
          </li>
        </ul>
      </fieldset>
	        <fieldset>
        <legend>{'Page photo (Outils, Infos et Commentaires)'|translate}</legend>
        <ul>
          <li>
            <label for="bg_toolbar"><strong>{'Fond de la barre d\'outils (#imageToolBar)'|translate}</strong></label>
            <input type="color" id="bg_toolbar" name="bg_toolbar" value="{$PMODUS_CONF.bg_toolbar}">
            <span class="pmodus-hex-code" id="val_bg_toolbar">{$PMODUS_CONF.bg_toolbar}</span>
          </li>
          <li>
            <label for="text_toolbar"><strong>{'Icônes / Texte barre d\'outils'|translate}</strong></label>
            <input type="color" id="text_toolbar" name="text_toolbar" value="{$PMODUS_CONF.text_toolbar}">
            <span class="pmodus-hex-code" id="val_text_toolbar">{$PMODUS_CONF.text_toolbar}</span>
          </li>
          <li>
            <label for="bg_image_info"><strong>{'Fond du cadre infos image (#imageInfos)'|translate}</strong></label>
            <input type="color" id="bg_image_info" name="bg_image_info" value="{$PMODUS_CONF.bg_image_info}">
            <span class="pmodus-hex-code" id="val_bg_image_info">{$PMODUS_CONF.bg_image_info}</span>
          </li>
          <li>
            <label for="text_image_info"><strong>{'Texte du cadre infos image'|translate}</strong></label>
            <input type="color" id="text_image_info" name="text_image_info" value="{$PMODUS_CONF.text_image_info}">
            <span class="pmodus-hex-code" id="val_text_image_info">{$PMODUS_CONF.text_image_info}</span>
          </li>
          <li>
            <label for="bg_comments"><strong>{'Fond des commentaires (#comments)'|translate}</strong></label>
            <input type="color" id="bg_comments" name="bg_comments" value="{$PMODUS_CONF.bg_comments}">
            <span class="pmodus-hex-code" id="val_bg_comments">{$PMODUS_CONF.bg_comments}</span>
          </li>
          <li>
            <label for="text_comments"><strong>{'Texte des commentaires'|translate}</strong></label>
            <input type="color" id="text_comments" name="text_comments" value="{$PMODUS_CONF.text_comments}">
            <span class="pmodus-hex-code" id="val_text_comments">{$PMODUS_CONF.text_comments}</span>
          </li>
        </ul>
      </fieldset>
    </div>

    <div class="pmodus-right-col">
      <div class="pmodus-preview-wrapper">
        <div class="pmodus-preview-label">{'Aperçu en direct'|translate}</div>
        <div id="pmodus-preview-body">
          <div id="pmodus-preview-header">
            <span>Ma Galerie Piwigo</span>
            <span id="pmodus-preview-search">Rechercher...</span>
          </div>
          <div id="pmodus-preview-toolbar">
            <span>&#9664; Précédente | Suivante &#9654;</span>
            <span>&#9881; &#11015; &#8505;</span>
          </div>
          <div class="pmodus-preview-main">
            <div id="pmodus-preview-menubar">
              <strong>Albums &#9662;</strong>
              <div id="pmodus-preview-dropdown">
                <span style="opacity:0.8;font-size:11px;">Menu déroulant :</span>
                <ul>
                  <li><a href="#" class="pmodus-dropdown-link" onclick="return false;">Vacances</a></li>
                                    <li><a href="#" class="pmodus-dropdown-link" onclick="return false;">Vacances</a> <span class="pmodus-preview-count">(24)</span></li>
                  <li><a href="#" class="pmodus-dropdown-link" onclick="return false;">Paysages</a> <span class="pmodus-preview-count">(15)</span></li>

                  <li><a href="#" class="pmodus-dropdown-link" onclick="return false;">Paysages</a></li>
                </ul>
              </div>
            </div>
            <div class="pmodus-preview-content">
              <p style="margin-top:0;">Texte principal de la galerie.</p>
              <p><a href="#" id="pmodus-preview-link" onclick="return false;">Exemple de lien</a></p>
              <div class="pmodus-preview-thumbs">
                <div class="pmodus-thumb">Photo 1</div>
                <div class="pmodus-thumb">Photo 2</div>
              </div>
              <div id="pmodus-preview-info">
                <strong>Informations de l'image :</strong><br>
                Dimensions : 4000 x 3000 px
              </div>
              <div id="pmodus-preview-comments">
                <strong>Commentaires :</strong><br>
                <em>Jean :</em> Très belle photo !
              </div>
            </div>
          </div>
        </div>
      </div>

      <p class="formButtons pmodus-actions-box">
        <input type="submit" name="submit_pmodus" value="{'Enregistrer les couleurs'|translate}" class="submit">
        <input type="submit" name="reset_pmodus" value="{'Réinitialiser par défaut'|translate}" onclick="return confirm('Réinitialiser toutes les couleurs ?');">
      </p>
    </div>
  </div>
</form>

{literal}
<script>
document.addEventListener('DOMContentLoaded', function() {
  const keys = ['bg_body', 'text_body', 'text_link', 'text_link_hover', 'bg_header', 'text_header', 'bg_menubar', 'text_menubar', 'bg_dropdown', 'text_dropdown', 'bg_search', 'text_search', 'bg_toolbar', 'text_toolbar', 'bg_image_info', 'text_image_info', 'bg_comments', 'text_comments'];
  const inputs = {};
  keys.forEach(k => inputs[k] = document.getElementById(k));

  const previewBody = document.getElementById('pmodus-preview-body');
  const previewHeader = document.getElementById('pmodus-preview-header');
  const previewSearch = document.getElementById('pmodus-preview-search');
  const previewToolbar = document.getElementById('pmodus-preview-toolbar');
  const previewMenubar = document.getElementById('pmodus-preview-menubar');
  const previewDropdown = document.getElementById('pmodus-preview-dropdown');
  const previewLink = document.getElementById('pmodus-preview-link');
  const previewInfo = document.getElementById('pmodus-preview-info');
  const previewComments = document.getElementById('pmodus-preview-comments');
  const dropdownLinks = document.querySelectorAll('.pmodus-dropdown-link');
  const previewCounts = document.querySelectorAll('.pmodus-preview-count');


  function updatePreview() {
    keys.forEach(k => {
      const lbl = document.getElementById('val_' + k);
      if (lbl) lbl.textContent = inputs[k].value;
    });
    previewBody.style.backgroundColor = inputs.bg_body.value;
    previewBody.style.color = inputs.text_body.value;
    previewHeader.style.backgroundColor = inputs.bg_header.value;
    previewHeader.style.color = inputs.text_header.value;
    previewSearch.style.backgroundColor = inputs.bg_search.value;
    previewSearch.style.color = inputs.text_search.value;
    previewToolbar.style.backgroundColor = inputs.bg_toolbar.value;
    previewToolbar.style.color = inputs.text_toolbar.value;
    previewMenubar.style.backgroundColor = inputs.bg_menubar.value;
    previewMenubar.style.color = inputs.text_menubar.value;
    previewDropdown.style.backgroundColor = inputs.bg_dropdown.value;
    previewDropdown.style.color = inputs.text_dropdown.value;
    dropdownLinks.forEach(l => l.style.color = inputs.text_dropdown.value);
        previewCounts.forEach(c => c.style.color = inputs.text_album_count.value);
    previewInfo.style.backgroundColor = inputs.bg_image_info.value;
    previewInfo.style.color = inputs.text_image_info.value;
    previewComments.style.backgroundColor = inputs.bg_comments.value;
    previewComments.style.color = inputs.text_comments.value;
    previewLink.style.color = inputs.text_link.value;
  }

  previewLink.addEventListener('mouseenter', () => previewLink.style.color = inputs.text_link_hover.value);
  previewLink.addEventListener('mouseleave', () => previewLink.style.color = inputs.text_link.value);
  keys.forEach(k => inputs[k].addEventListener('input', updatePreview));
  updatePreview();
});
</script>
{/literal}