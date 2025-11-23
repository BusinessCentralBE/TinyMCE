var textarea = null;

function Init()
{
    if(textarea == null) {
        textarea = document.createElement('textarea');
        textarea.id = 'tinymce';

        document.getElementById('controlAddIn').appendChild(textarea);
    }

    tinymce.init({
        selector: '#tinymce',
        license_key: 'gpl',
        plugins: [
            'table', 'save', 'charmap', 'emoticons'
        ],
        toolbar: "save | undo redo | blocks fontfamily fontsize | bold italic underline strikethrough | align numlist bullist table | forecolor backcolor removeformat | charmap emoticons  ",
        save_onsavecallback: () => {
            console.log('Saved');
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('Saved', [textarea.value]);
        }
    });
}

function SetHTML(Html)
{
    textarea.value = Html;
}