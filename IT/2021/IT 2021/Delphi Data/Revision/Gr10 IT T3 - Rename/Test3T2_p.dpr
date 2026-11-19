program Test3T2_p;

uses
  Vcl.Forms,
  Test3T2_u in 'Test3T2_u.pas' {frmT3};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmT3, frmT3);
  Application.Run;
end.
