program TestT3_P;

uses
  Vcl.Forms,
  TestT3_U in 'TestT3_U.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
