unit GUI_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.jpeg, Vcl.Imaging.pngimage,
  ADODB;

type
  TForm1 = class(TForm)
    pgcGUI: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    tblHomePage: TLabel;
    btnNext: TButton;
    tblSpectator: TLabel;
    dbgScores: TDBGrid;
    dbgComp: TDBGrid;
    lblScore: TLabel;
    lblComp: TLabel;
    btnShowComp: TButton;
    btnShowScore: TButton;
    tblRegist: TLabel;
    edtName: TEdit;
    edtSurname: TEdit;
    edtStageName: TEdit;
    edtBirthDate: TEdit;
    edtID: TEdit;
    edtTelephoneNumber: TEdit;
    btnDone: TButton;
    tblCompetitor: TLabel;
    dbgComp2: TDBGrid;
    btnShow3: TButton;
    tblWorker: TLabel;
    rgbMany: TRadioGroup;
    btnGo: TButton;
    cmbStance: TComboBox;
    TabSheet6: TTabSheet;
    redOutputOne: TRichEdit;
    lblPlay: TLabel;
    redOutputTwo: TRichEdit;
    lblPlayer1: TLabel;
    lblPlayer2: TLabel;
    btnDisplay: TButton;
    imgHome: TImage;
    RadioGroup1: TRadioGroup;
    btnRegister: TButton;
    Button1: TButton;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    imgHomeW: TImage;
    Label1: TLabel;
    Image5: TImage;
    Label2: TLabel;
    Image6: TImage;
    Label3: TLabel;
    Image7: TImage;
    Label4: TLabel;
    Image8: TImage;
    Image9: TImage;
    Label5: TLabel;
    btnRoShamBo: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Image9Click(Sender: TObject);
    procedure imgHomeWClick(Sender: TObject);
    procedure Image5Click(Sender: TObject);
    procedure Image6Click(Sender: TObject);
    procedure Image7Click(Sender: TObject);
    procedure btnRoShamBoClick(Sender: TObject);
  private
    { Private declarations }
    procedure connect;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  tblInformation: TADOTable;
  tblParticipants: TADOTable;
  tblTourn: TADOTable;

  dscInformation: TDataSource;
  dscParticipants: TDataSource;
  dscTourn: TDataSource;
  dbConnect: TADOConnection;

implementation

{$R *.dfm}
{ TForm1 }

procedure TForm1.btnRoShamBoClick(Sender: TObject);
var
  iNum, iNum2: integer;
  sChoose, sChoose2: string;
begin
  iNum := random(3 - 1 + 1) + 1;
  iNum2 := random(3 - 1 + 1) + 1;
  while iNum = iNum2 do
  begin
    iNum := random(3 - 1 + 1) + 1;
    iNum2 := random(3 - 1 + 1) + 1;
  end;
  case iNum of
    1:
      sChoose := 'Rock';
    2:
      sChoose := 'Paper';
    3:
      sChoose := 'Scissors';
  end;
  redOutputOne.Lines.Add(sChoose);

  case iNum2 of
    1:
      sChoose2 := 'Rock';
    2:
      sChoose2 := 'Paper';
    3:
      sChoose2 := 'Scissors';
  end;
  redOutputTwo.Lines.Add(sChoose2);

  // Actual Rock, Paper, Scissors

  if (sChoose = 'Rock') AND (sChoose2 = 'Rock') then
  begin
    redOutputOne.Lines.Add('Draw');
    redOutputTwo.Lines.Add('Draw');
  end;
  if (sChoose = 'Rock') AND (sChoose2 = 'Paper') then
  begin
    redOutputTwo.Lines.Add('Player 2 WINS');
  end;
  if (sChoose = 'Rock') AND (sChoose2 = 'Scissors') then
  begin
    redOutputOne.Lines.Add('Player 1 Wins');
  end;

  // Paper version

  if (sChoose = 'Paper') AND (sChoose2 = 'Rock') then
  begin
    redOutputOne.Lines.Add('Player 1 WINS');
  end;
  if (sChoose = 'Paper') AND (sChoose2 = 'Paper') then
  begin
    redOutputTwo.Lines.Add('Draw');
    redOutputOne.Lines.Add('Draw');
  end;
  if (sChoose = 'Paper') AND (sChoose2 = 'Scissors') then
  begin
    redOutputTwo.Lines.Add('Player 2 Wins');
  end;

  // Scissor version
  if (sChoose = 'Scissor') AND (sChoose2 = 'Rock') then
  begin
    redOutputTwo.Lines.Add('Player 2 WINS');
  end;
  if (sChoose = 'Scissor') AND (sChoose2 = 'Paper') then
  begin
    redOutputOne.Lines.Add('Player 1 WINS');
  end;
  if (sChoose = 'Scissor') AND (sChoose2 = 'Scissors ') then
  begin
    redOutputOne.Lines.Add('Draw');
    redOutputTwo.Lines.Add('Draw');
  end;

end;

procedure TForm1.connect;
begin
  dbConnect := TADOConnection.Create(self);
  dbConnect.Connected := false;
  dbConnect.LoginPrompt := false;
  dbConnect.Close;
  dbConnect.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source ='
    + ExtractFilePath(ParamStr(0)) + 'Tourn_DB.mdb' +
    '; Persist Security Info = False';
  dbConnect.Open;

  tblInformation := TADOTable.Create(self);
  tblInformation.Connection := dbConnect;
  tblInformation.TableName := 'tblInformation';
  // (Go back to access and check the name of your table)
  tblInformation.Open;

  tblParticipants := TADOTable.Create(self);
  tblParticipants.Connection := dbConnect;
  tblParticipants.TableName := 'tblParticipants';
  // (Go back to access and check the name of your table)
  tblParticipants.Open;

  tblTourn := TADOTable.Create(self);
  tblTourn.Connection := dbConnect;
  tblTourn.TableName := 'tblTourn';
  // (Go back to access and check the name of your table)
  tblTourn.Open;

  dscInformation := TDataSource.Create(self);
  dscInformation.DataSet := tblInformation;

  dscParticipants := TDataSource.Create(self);
  dscParticipants.DataSet := tblParticipants;

  dscTourn := TDataSource.Create(self);
  dscTourn.DataSet := tblTourn;

  dbgScores.DataSource := dscTourn;
  dbgComp.DataSource := dscInformation;
  dbgComp2.DataSource := dscParticipants;

end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  connect;
end;

procedure TForm1.Image5Click(Sender: TObject);
begin
  pgcGUI.TabIndex := 0;
end;

procedure TForm1.Image6Click(Sender: TObject);
begin
  pgcGUI.TabIndex := 0;
end;

procedure TForm1.Image7Click(Sender: TObject);
begin
  pgcGUI.TabIndex := 0;
end;

procedure TForm1.Image9Click(Sender: TObject);
begin
  pgcGUI.TabIndex := 0;
end;

procedure TForm1.imgHomeWClick(Sender: TObject);
begin
  pgcGUI.TabIndex := 0;
end;

end.
