unit first_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Samples.Spin, Vcl.ComCtrls;

type
  TForm1 = class(TForm)
    pnlBack: TPanel;
    lblHeading: TLabel;
    lblInstruction: TLabel;
    lblNameSurname: TLabel;
    edtNameSurname: TEdit;
    lblGrade: TLabel;
    cmbGrade: TComboBox;
    lblAge: TLabel;
    spnAge: TSpinEdit;
    pnlSecond: TPanel;
    redOutput: TRichEdit;
    btnAccept: TButton;
    procedure btnAcceptClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btnAcceptClick(Sender: TObject);
  var
   sNameSurname : string;
begin
   sNameSurname := edtNameSurname.Text;
   redOutput.Lines.Add(sNameSurname);
end;

end.
