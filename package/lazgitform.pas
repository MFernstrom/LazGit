unit lazgitform;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls, Types,
  Process, LazIDEIntf;

type

  TFileStatus = (fsModified, fsAdded, fsDeleted, fsRenamed, fsUntracked);

  TGitStatus = record
    Staged,        // X column
    WorkTree: Char;// Y column
    Path: string;
    OldPath: string; // only set for R/C
  end;

  { TLazGitIntegrationForm }

  TLazGitIntegrationForm = class(TForm)
    Button1: TButton;
    GitLogo: TImage;
    ListBox1: TListBox;
    Memo1: TMemo;
    Timer1: TTimer;
    procedure Button1Click(Sender: TObject);
    procedure FillFileList;
    procedure ListBox1DrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
  private

  public

  end;
const
  StatusColor: array[TFileStatus] of TColor = (
    clRed,          // M - modified
    clGreen,        // A - added
    clGray,         // D - deleted
    clBlue,         // R - renamed
    clMaroon        // ? - untracked
  );

//var
//  LazGitIntegrationForm: TLazGitIntegrationForm;

implementation

{$R *.lfm}

{ TLazGitIntegrationForm }

procedure TLazGitIntegrationForm.Button1Click(Sender: TObject);
begin
  Memo1.Text:= LazarusIDE.ActiveProject.Directory;
end;

{ Returns True if the output is valid git status output }
function RunGitStatus(const Dir: string; out StatusText: string): Boolean;
var
  ExitCode: integer;
begin
  ExitCode := -1;
  Result := false;
  RunCommandIndir(Dir, 'git',
    ['status', '--porcelain=v1', '--untracked-files=all', '-z'],
    StatusText, ExitCode);

    Result := ExitCode = 0;
end;

function NextField(const S: string; var P: integer): string;
var
  Nul: integer;
begin
  Nul := Pos(#0, S, P);
  if Nul = 0 then Nul := Length(S) + 1;
  Result := Copy(S, P, Nul - P);
  P := Nul + 1;
end;

procedure TLazGitIntegrationForm.FillFileList;
var
  StatusText: string;
  P, CodeLen: integer;
  Code, Path, Nxt, RepoDir: string;
begin
  RepoDir := LazarusIDE.ActiveProject.Directory;

  ListBox1.Items.BeginUpdate;
  try
    ListBox1.Items.Clear;
    if not RunGitStatus(RepoDir, StatusText) then Exit; // not a repo / git missing

    P := 1;
    while P <= Length(StatusText) do
    begin
      Code  := NextField(StatusText, P);   // e.g. 'M  src/unit1.pas'
      Nxt  := Copy(Code, 4, MaxInt);      // strip 'XY '
      // '??', ' M', 'MM', 'A ', 'R ', ' D', 'UU', ...
      // rename/copy: the NEXT field is the original path
      // -> consume it here if Code[1] is 'R' or 'C'

      //ListBox1.Items.AddObject(Copy(Code, 1, 2) + '  ' + Nxt,
      //  TObject(Ord(StatusCodeToEnum(Copy(Code, 1, 2)))));
    end;
  finally
    ListBox1.Items.EndUpdate;
  end;
end;

procedure TLazGitIntegrationForm.ListBox1DrawItem(Control: TWinControl;
  Index: Integer; ARect: TRect; State: TOwnerDrawState);
var
  Status: TFileStatus;
begin
  with ListBox1 do
  begin
    Status := TFileStatus(Items.Objects[Index]);

    if odSelected in State then
      Canvas.Brush.Color := clHighlight
    else
      Canvas.Brush.Color := clWindow;
    Canvas.FillRect(ARect);

    // status letter in its color
    Canvas.Font.Color := StatusColor[Status];
    Canvas.TextOut(ARect.Left + 6, ARect.Top + 2,
      Copy(Items[Index], 1, 3));

    // file name
    if odSelected in State then
      Canvas.Font.Color := clHighlightText
    else
      Canvas.Font.Color := clWindowText;
    Canvas.TextOut(ARect.Left + 30, ARect.Top + 2,
      Trim(Copy(Items[Index], 4, MaxInt)));
  end;
end;

end.

