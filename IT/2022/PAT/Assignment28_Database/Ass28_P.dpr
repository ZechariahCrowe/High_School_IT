program Ass28_P;

uses
  Vcl.Forms,
  Ass28_U in 'Ass28_U.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
