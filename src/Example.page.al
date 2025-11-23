page 50120 "STA Example"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Integer;
    SourceTableTemporary = true;
    Caption = 'TinyMCE Example';
    AdditionalSearchTerms = 'TinyMCE';

    layout
    {
        area(Content)
        {
            group(Editor)
            {
                Caption = 'TinyMCE Editor';

                usercontrol(tinymce; "STA TinyMC Editor")
                {
                    trigger OnReady()
                    begin
                        CurrPage.tinymce.Init();
                        CurrPage.tinymce.SetHTML('<h1>Hello World!</h1>');
                    end;

                    trigger Saved(Html: Text)
                    begin
                        Content := Html;
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Number := 1;
        Rec.Insert(false);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        Message(Content);
    end;

    var
        Content: Text;
}