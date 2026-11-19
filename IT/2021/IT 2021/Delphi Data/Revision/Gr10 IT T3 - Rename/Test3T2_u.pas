// Your name and surname
unit Test3T2_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Math,
  Vcl.Samples.Spin, jpeg;

type
  TfrmT3 = class(TForm)
    Panel2: TPanel;
    edtNameSurname: TEdit;
    Label2: TLabel;
    rgpTitle: TRadioGroup;
    btnQ1Display: TButton;
    pnlOutput: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    spnAge: TSpinEdit;
    Panel1: TPanel;
    Label1: TLabel;
    btnQ2Guess: TButton;
    lblNumGuess: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    lblMessage: TLabel;
    imgEmoji: TImage;
    btnGenerate: TButton;
    GroupBox1: TGroupBox;
    spnGuess: TSpinEdit;
    procedure btnQ2GuessClick(Sender: TObject);
    procedure btnQ1DisplayClick(Sender: TObject);
    procedure btnGenerateClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmT3: TfrmT3;
  // Provided code
  iNumGuesses: integer = 0;
  iRandom: integer;

implementation

{$R *.dfm}

// 1. Button [Q1 Display]
procedure TfrmT3.btnQ1DisplayClick(Sender: TObject);
var
  iAge: integer;
  sNameAndSurname, sTitle: string;
begin
  // Add your code here
  sNameAndSurname := edtNameSurname.Text;
  iAge := spnAge.Value;
  sTitle := rgpTitle.Items[rgpTitle.ItemIndex];
  if iAge >= 60 then
  begin
    pnlOutput.Caption := 'Welcome ' + sTitle + ' ' + sNameAndSurname + ' ' +
      ' , you qualify to register';
  end;
  if iAge < 60 then
  begin
    pnlOutput.Caption := ' Welcom ' + sTitle + ' ' + sNameAndSurname;
  end;
end;

// 2.1 Button [Generate]
procedure TfrmT3.btnGenerateClick(Sender: TObject);
begin
  // Code provided - do not change
  btnGenerate.Enabled := false;

  // Add your code here
   iRandom := Random(30 - 20 + 1)+20;
end;

// 2.2	 Button [Q2 Guess]
procedure TfrmT3.btnQ2GuessClick(Sender: TObject);
begin
  // 2.2.1


  // 2.2.2

end;

end.
