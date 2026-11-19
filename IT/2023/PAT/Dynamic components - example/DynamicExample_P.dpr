program DynamicExample_P;

uses
  Vcl.Forms,
  DynamicExample_U in 'DynamicExample_U.pas' {Form2};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
