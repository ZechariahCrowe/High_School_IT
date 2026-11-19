unit Ex_P;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls, Vcl.WinXPickers, Vcl.Imaging.jpeg,
  Vcl.WinXCalendars;

type
  TForm1 = class(TForm)
    pgcPAT: TPageControl;
    TabSheet1: TTabSheet;
    tshEncryption: TTabSheet;
    tshDecryption: TTabSheet;
    Image1: TImage;
    Button1: TButton;
    Image2: TImage;
    Image3: TImage;
    Panel1: TPanel;
    CheckBox1: TCheckBox;
    grpEnct: TGroupBox;
    memEncr: TMemo;
    btnNext1: TButton;
    Image5: TImage;
    Image4: TImage;
    Panel2: TPanel;
    rgpTypeInput: TRadioGroup;
    TabSheet2: TTabSheet;
    Image6: TImage;
    GroupBox1: TGroupBox;
    Button2: TButton;
    edtname: TEdit;
    edtSurname: TEdit;
    edtAge: TEdit;
    lblStatus: TLabel;
    dtpDatum: TDateTimePicker;
    Button3: TButton;
    tcpDate: TCalendarPicker;
    procedure Image2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure btnNext1Click(Sender: TObject);
    procedure rgpTypeInputClick(Sender: TObject);
    procedure clrDateChange(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  sLine: string;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  pgcPAT.ActivePageIndex := 2;
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  sDate : string;
begin
  sDate := DateToStr(dtpDatum.Date);
  ShowMessage(sDate);
  sDate := datetostr(tcpDate.Date);
  ShowMessage(sDate);
end;

procedure TForm1.btnNext1Click(Sender: TObject);
begin
  grpEnct.Visible := false;
end;

procedure TForm1.clrDateChange(Sender: TObject);
var
 sDate : string;
begin

end;

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
  grpEnct.Visible := true;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  pgcPAT.ActivePageIndex := 0;
  grpEnct.Visible := false;
  lblStatus.Visible := false;
end;

procedure TForm1.Image2Click(Sender: TObject);
begin
  pgcPAT.ActivePageIndex := 1;
end;

procedure TForm1.Image3Click(Sender: TObject);
begin
  // Move back to home screen
  pgcPAT.ActivePageIndex := 0;
end;

procedure TForm1.rgpTypeInputClick(Sender: TObject);
var
  tFile: TextFile;
  iCnt: integer;
  iNum: integer;
  iPos: integer;
  sLine, sCode, sName, sSurname: string;
  bFound: boolean;
begin
  //
  if rgpTypeInput.ItemIndex = 1 then
  begin
    bFound := false;
    sCode := InputBox('Input', 'Enter code', '');
    AssignFile(tFile, 'data.txt');
    try
      reset(tFile);
      // loop throudh file
      while NOT eof(tFile) do
      begin
        Readln(tFile, sLine);
        if pos(sCode, sLine) = 1 then
        begin
          lblStatus.Font.Color := clGreen;
          lblStatus.Caption := 'Found in textfile';
          iPos := pos(';', sLine);
          delete(sLine, 1, iPos);
          iPos := pos(';', sLine);
          sName := copy(sLine, 1, iPos - 1);
          delete(sLine, 1, iPos);
          iPos := pos(';', sLine);
          sSurname := copy(sLine, 1, iPos - 1);
          delete(sLine, 1, iPos);
          edtname.Text := sName;
          edtSurname.Text := sSurname;
          edtAge.Text := sLine;
          bFound := true;
        end;

      end;
    except

    end;
  end;
  if bFound = false then
  begin
    lblStatus.Font.Color := clRed;
    lblStatus.Caption := 'NOT Found in textfile';

  end;
  lblStatus.Visible := true;
end;

end.
