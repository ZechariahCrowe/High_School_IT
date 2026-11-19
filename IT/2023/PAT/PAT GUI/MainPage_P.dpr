program MainPage_P;

uses
  Vcl.Forms,
  MainPage_U in 'MainPage_U.pas' {frmMain},
  SecondPage_U in 'SecondPage_U.pas' {frm2};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMain, frmMain);
  Application.CreateForm(Tfrm2, frm2);
  Application.Run;
end.
