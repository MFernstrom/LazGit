unit lazgitform;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TLazGitIntegrationForm }

  TLazGitIntegrationForm = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private

  public

  end;

//var
//  LazGitIntegrationForm: TLazGitIntegrationForm;

implementation

{$R *.lfm}

{ TLazGitIntegrationForm }

procedure TLazGitIntegrationForm.Button1Click(Sender: TObject);
begin
  showmessage('Test');
end;

end.

