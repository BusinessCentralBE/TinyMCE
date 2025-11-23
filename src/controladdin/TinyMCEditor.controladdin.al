controladdin "STA TinyMC Editor"
{
    RequestedHeight = 600;
    MinimumHeight = 600;
    MaximumHeight = 600;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts =
        './src/tinymce/tinymce.min.js',
        './src/tinymce/models/dom/model.min.js',
        './src/tinymce/themes/silver/theme.min.js',
        './src/tinymce/icons/default/icons.min.js',
        './src/tinymce/plugins/save/plugin.min.js',
        './src/tinymce/plugins/table/plugin.min.js',
        './src/tinymce/plugins/charmap/plugin.min.js',
        './src/tinymce/plugins/emoticons/plugin.min.js',
        './tinymce.js';
    StyleSheets =
        './src/tinymce/skins/content/default/content.min.css',
        './src/tinymce/skins/ui/oxide/skin.min.css',
        './src/tinymce/skins/ui/oxide/content.min.css';
    StartupScript = './startup.js';

    event OnReady();

    event Saved(Html: Text);

    procedure Init();

    procedure SetHTML(Html: Text);
}