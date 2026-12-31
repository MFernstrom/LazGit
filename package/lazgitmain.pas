unit lazgitmain;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, MenuIntf, IDECommands, LazIDEIntf, IDEWindowIntf, lazgitform;

procedure Register;

var GitIDEWindow: TLazGitIntegrationForm = nil;

implementation

procedure ShowGitWindow(Sender: TObject);
begin
  IDEWindowCreators.ShowForm('GitIDEWindow', false);
end;

procedure CreateLazIntegrationIDEWindow(Sender: TObject; aFormName: string;
  var AForm: TCustomForm; DoDisableAutoSizing: boolean);
begin
  // check the name
  if CompareText(aFormName,'GitIDEWindow')<>0 then exit;
  // create the form if not already done and disable autosizing
  IDEWindowCreators.CreateForm(GitIDEWindow, TLazGitIntegrationForm, DoDisableAutoSizing, LazarusIDE.OwningComponent);
  //IDEWindowCreators.CreateForm(GitIDEWindow,TCustomForm,DoDisableAutosizing,LazarusIDE.OwningComponent);
  AForm:=GitIDEWindow;
end;

procedure Register;
begin
  RegisterIDEMenuCommand(mnuTools, 'GitIdeShowWindow',
    'Git Integration', nil, @ShowGitWindow);

  IDEWindowCreators.Add('GitIDEWindow',@CreateLazIntegrationIDEWindow,nil,'100','50%','+300','+20%');
end;

end.

