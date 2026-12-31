unit lazgitmain;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, MenuIntf, IDECommands, LazIDEIntf, IDEWindowIntf, lazgitform;

procedure Register;

var LazGitIntegrationForm: TLazGitIntegrationForm = nil;

implementation

procedure ShowGitWindow(Sender: TObject);
begin
  IDEWindowCreators.ShowForm('LazGitIntegrationForm', false);
end;

procedure CreateLazIntegrationIDEWindow(Sender: TObject; aFormName: string;
  var AForm: TCustomForm; DoDisableAutoSizing: boolean);
begin
  // check the name
  if CompareText(aFormName,'LazGitIntegrationForm')<>0 then exit;
  // create the form if not already done and disable autosizing
  IDEWindowCreators.CreateForm(LazGitIntegrationForm, TLazGitIntegrationForm, DoDisableAutoSizing, LazarusIDE.OwningComponent);
  //IDEWindowCreators.CreateForm(LazGitIntegrationForm,TCustomForm,DoDisableAutosizing,LazarusIDE.OwningComponent);
  AForm:=LazGitIntegrationForm;
end;

procedure Register;
begin
  RegisterIDEMenuCommand(mnuTools, 'GitIdeShowWindow',
    'Git Integration', nil, @ShowGitWindow);

  IDEWindowCreators.Add('LazGitIntegrationForm',@CreateLazIntegrationIDEWindow,nil,'100','50%','+300','+20%');
end;

end.

