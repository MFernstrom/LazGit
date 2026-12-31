{ This file was automatically created by Lazarus. Do not edit!
  This source is only used to compile and install the package.
 }

unit lazgit;

{$warn 5023 off : no warning about unused units}
interface

uses
  lazgitform, lazgitmain, LazarusPackageIntf;

implementation

procedure Register;
begin
  RegisterUnit('lazgitmain', @lazgitmain.Register);
end;

initialization
  RegisterPackage('lazgit', @Register);
end.
