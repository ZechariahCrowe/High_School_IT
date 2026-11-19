unit GUI_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.jpeg, Vcl.Imaging.pngimage,
  ADODB, math;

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
    edtID: TEdit;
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
    rgbCOrW: TRadioGroup;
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
    cmbSkill: TComboBox;
    Label6: TLabel;
    Button2: TButton;
    Button3: TButton;
    redSpectator: TRichEdit;
    dtpDate: TDateTimePicker;
    procedure FormCreate(Sender: TObject);
    procedure Image9Click(Sender: TObject);
    procedure imgHomeWClick(Sender: TObject);
    procedure Image5Click(Sender: TObject);
    procedure Image6Click(Sender: TObject);
    procedure Image7Click(Sender: TObject);
    procedure btnRoShamBoClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnDoneClick(Sender: TObject);
    procedure Label6Click(Sender: TObject);
    procedure btnGoClick(Sender: TObject);
    procedure rgbCOrWClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure btnShowScoreClick(Sender: TObject);
    procedure btnDisplayClick(Sender: TObject);
    procedure btnShowCompClick(Sender: TObject);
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

  sUser: string;

  arrLogin: array [1 .. 16] of string;
  arrUsers: array [1 .. 16] of string;

implementation

{$R *.dfm}
{ TForm1 }

procedure TForm1.btnDisplayClick(Sender: TObject);
var
  sComp1, sComp2: string;
  sResult1, sResult2: string;
  iRound: integer;
begin
  sComp1 := InputBox('Input', 'Enter player 1s Name', '');
  sComp2 := InputBox('Input', 'Enter player 2s Name', '');
  sResult1 := InputBox('Input', 'Enter player 1s results', '');
  sResult2 := InputBox('Input', 'Enter player 2s results', '');
  if length(sResult1) > length(sResult2) then
  begin
    redOutputOne.Lines.Add(sResult1);
    redOutputTwo.Lines.Add(sResult2 + #9 + 'Progresses to the next round');
    tblInformation.First;
    while not tblInformation.Eof do
    begin
      if tblInformation['SkaterNickname'] = sComp2 then
      begin
        iRound := tblInformation['RoundID'] + 1;
        tblInformation.Edit;         // <-------------- UPDATE FUNCTION
        tblInformation['RoundID'] := iRound;
        tblInformation.Post;
      end;
    end;

  end
  else
  begin
    redOutputOne.Lines.Add(sResult1 + #9 + 'Progresses to the next round');
    redOutputTwo.Lines.Add(sResult2);
    tblInformation.First;
    while not tblInformation.Eof do
    begin
      if tblInformation['SkaterNickname'] = sComp2 then
      begin
        iRound := tblInformation['RoundID'] + 1;
        tblInformation.Edit;
        tblInformation['RoundID'] := iRound;
        tblInformation.Post;
      end;
    end;
  end;
end;

procedure TForm1.btnDoneClick(Sender: TObject);
var
  sName, sSurname, sNickname, sStance, sSkill, sID: string;
  dTemp, dNow: TDate;
  rNum: real;
  // populate text file variables
  tFile: TextFile;
  sSeparate: string;
begin
  AssignFile(tFile, 'Register.txt');
  try
    append(tFile)
  except
    showmessage('File does not exist');
    exit;
  end;
  // Enter information
  sName := edtName.Text;
  sSurname := edtSurname.Text;
  sNickname := edtStageName.Text;
  sStance := cmbStance.Text;

  // Work out age from DateTimePicker
  dTemp := dtpDate.Date;
  dNow := Now;
  rNum := dNow - dTemp;
  rNum := floor(rNum / 365);

  sSkill := cmbSkill.Text;
  sID := edtID.Text;

  if (sName <> '') OR (sSurname <> '') OR (sNickname <> '') OR (sID <> '') then
  begin
    // populate textfile
    sSeparate := '*************';
    Writeln(tFile, sName);
    Writeln(tFile, sSurname);
    Writeln(tFile, sNickname);
    Writeln(tFile, sStance);
    Writeln(tFile, rNum);
    Writeln(tFile, sSkill);
    Writeln(tFile, sSeparate);


    // Insert into database               <-------------iNSERT FUNCTION
    // if (length(sID) = 13) AND (rNum < 80) AND (rNum > 10) then
    // begin
    // tblInformation.Insert;
    // tblInformation['SkaterNickname'] := sNickname;
    // tblInformation['SkaterFirstName'] := sName;
    // tblInformation['SkaterSurname'] := sSurname;
    // tblInformation['SkaterStance'] := sStance;
    // tblInformation['Age'] := rNum;
    // tblInformation['Skill'] := sSkill;
    // // tblInformation['ID'] := sID;
    // tblInformation.Post;
    // showmessage('Thank you');
    // end;
  end
  else
  begin
    showmessage('Please enter what is asked of you.');
    showmessage('Press the help button on left corner if needed');
  end;

end;

procedure TForm1.btnGoClick(Sender: TObject);
var
  // Competitors variables - used to add records
  sName, sSurname, sNickname, sStance, sSkill: string;
  iAge: integer;

  // Remove variables
  iID: integer;
  bFound: boolean;
begin
  if rgbMany.ItemIndex = 0 then
  begin

  end;
  if rgbMany.ItemIndex = 1 then
  begin
    bFound := false;
    tblInformation.First;
    iID := StrToInt(InputBox('Input', 'Enter SkaterID', ''));
    while not(tblInformation.Eof) and (bFound = false) do
    begin
      if tblInformation['SkaterID'] = iID then
      begin
        tblInformation.Delete;        //  <----------- DELETE FUNCTION
        bFound := true;
        showmessage('Record deleted')
      end;
    end;
  end;
  if rgbMany.ItemIndex = 2 then
  begin
    pgcGUI.TabIndex := 5;
  end;

end;

procedure TForm1.btnNextClick(Sender: TObject);
var
  sPass: string;
  // Variables for competitors
  iCount: integer;
  sSkater, sPassword: string;

  bFoundUser: boolean;
  // Password for competitors
  iCounter: integer;
  bFoundPass: boolean;
begin
  // Navigation to tab (Competitor and Worker)
  if rgbCOrW.ItemIndex = 0 then
  begin
    iCount := 0;
    iCounter := 0;
    bFoundUser := false;
    bFoundPass := false;
    sUser := uppercase(InputBox('Input', 'Enter First Name', ''));
    sPass := InputBox('Input', 'Enter Password', '');
    while (bFoundUser = false) and (iCount < 17) do
    begin
      inc(iCount);
      if sUser = arrUsers[iCount] then
      begin
        bFoundUser := true
      end
    end;

    // Password
    while (bFoundPass = false) AND (iCounter < 17) do
    begin
      inc(iCounter);
      if sPass = arrLogin[iCount] then
      begin
        bFoundPass := true;
      end;
    end;
    if (bFoundUser = true) AND (bFoundPass = true) AND (iCount = iCounter) then
    begin
      pgcGUI.TabIndex := 3;
    end
    else
      showmessage('Re-enter information');
  end;

  if rgbCOrW.ItemIndex = 1 then
  begin
    // Password to access worker tab
    sPass := InputBox('Password', 'Enter Password', '');
    if sPass = 'QW3RTY' then
    begin
      pgcGUI.TabIndex := 4;
    end
    else
      showmessage('Password incorrect');
  end;

end;

procedure TForm1.btnRegisterClick(Sender: TObject);
begin
  pgcGUI.TabIndex := 2;
end;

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

  case iNum2 of
    1:
      sChoose2 := 'Rock';
    2:
      sChoose2 := 'Paper';
    3:
      sChoose2 := 'Scissors';
  end;

  // Actual Rock, Paper, Scissors
  if (sChoose = 'Rock') AND (sChoose2 = 'Paper') then
  begin
    redOutputTwo.Lines.Add('Player 2 WINS');
    redOutputOne.Lines.Add('Player 1 LOSES');
  end;
  if (sChoose = 'Rock') AND (sChoose2 = 'Scissors') then
  begin
    redOutputOne.Lines.Add('Player 1 WINS');
    redOutputTwo.Lines.Add('Player 2 LOSES');
  end;

  // Paper version

  if (sChoose = 'Paper') AND (sChoose2 = 'Rock') then
  begin
    redOutputOne.Lines.Add('Player 1 WINS');
    redOutputTwo.Lines.Add('Player 2 LOSES');
  end;
  if (sChoose = 'Paper') AND (sChoose2 = 'Scissors') then
  begin
    redOutputTwo.Lines.Add('Player 2 WINS');
    redOutputOne.Lines.Add('Player 1 LOSES');
  end;

  // Scissor version
  if (sChoose = 'Scissor') AND (sChoose2 = 'Rock') then
  begin
    redOutputTwo.Lines.Add('Player 2 WINS');
    redOutputOne.Lines.Add('Player 1 LOSES');
  end;
  if (sChoose = 'Scissor') AND (sChoose2 = 'Paper') then
  begin
    redOutputOne.Lines.Add('Player 1 WINS');
    redOutputTwo.Lines.Add('Player 2 LOSES');
  end;

end;

procedure TForm1.btnShowCompClick(Sender: TObject);
begin
 showmessage('1) David Jones' + #13 + '2) Zack Yeet' + #13 + '')
end;

procedure TForm1.btnShowScoreClick(Sender: TObject);
var
  sLine, sNickname, sSkaterStance, sSkill: string;
  iRound, iCount: integer;
begin
  // TABS
  redSpectator.Paragraph.TabCount := 3;
  redSpectator.Paragraph.Tab[0] := 150;
  redSpectator.Paragraph.Tab[1] := 350;
  redSpectator.Paragraph.Tab[2] := 425;
  redSpectator.Clear;
  tblInformation.First;
  // Enter Name of round
  sLine := InputBox('Input', 'Enter Round', '');
  if uppercase(sLine) = 'ROUND OF SIXTEEN' then
  begin
    redSpectator.Lines.Add('Round of Sixteen Participants');
  end;
  if uppercase(sLine) = 'QUARTERS' then
  begin
    redSpectator.Lines.Add('Quarters Participants');
  end;
  if uppercase(sLine) = 'SEMI-FINALS' then
  begin
    redSpectator.Lines.Add('Semi-finals Participants');
  end;
  if uppercase(sLine) = 'FINALS' then
  begin
    redSpectator.Lines.Add('Finals Participants');
  end;
  redSpectator.Lines.Add('Nickname' + #9 + 'Stance' + #9 + 'Skill');

  // Test through database
  for iCount := 1 to 20 do
  begin
    sNickname := tblInformation['SkaterNickname'];
    iRound := tblInformation['RoundID'];
    sSkaterStance := tblInformation['SkaterStance'];
    sSkill := tblInformation['Skill'];

    if (uppercase(sLine) = 'ROUND OF SIXTEEN') and (iRound = 1) then
    begin

      redSpectator.Lines.Add(sNickname + #9 + sSkaterStance + #9 + sSkill);
    end;

    if (uppercase(sLine) = 'QUATERS') and (iRound = 2) then
    begin

      redSpectator.Lines.Add(sNickname + #9 + sSkaterStance + #9 + sSkill);
    end;

    if (uppercase(sLine) = 'SEMI-FINALS') AND (iRound = 3) then
    begin

      redSpectator.Lines.Add(sNickname + #9 + sSkaterStance + #9 + sSkill);
    end;

    if (uppercase(sLine) = 'FINALS') AND (iRound = 4) then
    begin

      redSpectator.Lines.Add(sNickname + #9 + sSkaterStance + #9 + sSkill);
    end;
    tblInformation.Next;
  end;

end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  pgcGUI.TabIndex := 1;
end;

procedure TForm1.Button2Click(Sender: TObject);
VAR
  tFile: TextFile;
  sPass, sLine: string;
  sName, sSurn, sChar: string;
  iID, iRandom, iCount, iNum: integer;

begin
  iNum := 0;
  sChar := '!@#$%^&*';
  iCount := 0;
  iRandom := random(8 - 1 + 1) + 1;
  tblInformation.First;
  while not tblInformation.Eof do
  begin
    inc(iCount);
    sName := tblInformation['SkaterFirstName'];
    sSurn := tblInformation['SkaterSurname'];
    iID := tblInformation['SkaterID'];

    // Compiles a password   1 uppercase, 1 lowercase, 1 Number , 1 char, plus unique code
    inc(iNum);
    sPass := sName[1] + lowercase(sSurn[1]) + inttostr(iID) + sChar[iRandom] +
      '000' + inttostr(iNum);
    arrLogin[iCount] := sPass;
    tblInformation.Next;
  end;
  showmessage('populated successfully');

end;

procedure TForm1.Button3Click(Sender: TObject);
var
  iCount: integer;
  tFile: TextFile;
begin
  AssignFile(tFile, 'Login.txt');
  try
    append(tFile);
  except
    showmessage('File does not exist');
    exit;
  end;
  for iCount := 1 to length(arrLogin) do
  begin
    Writeln(tFile, arrLogin[iCount]);
  end;
  closefile(tFile);
end;

procedure TForm1.connect;
begin
  dbConnect := TADOConnection.Create(self);
  dbConnect.Connected := false;
  dbConnect.LoginPrompt := false;
  dbConnect.Close;
  dbConnect.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source ='
    + ExtractFilePath(ParamStr(0)) + 'Tournament_DB.mdb' +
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
var
  iCount: integer;
begin
  connect;
  redOutputOne.Lines.Add('RoShamBo');
  redOutputTwo.Lines.Add('RoShamBo');
  tblInformation.First;
  for iCount := 1 to 16 do
  begin
    arrUsers[iCount] := tblInformation['SkaterFirstName'];
    tblInformation.Next;
  end;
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

procedure TForm1.Label6Click(Sender: TObject);
begin
  showmessage('Your Name' + #13 + 'Your Surname' + #13 +
    'Your Nickname/Stage name' + #13 + 'Your Stance' + #13 +
    'Your date of birth' + #13 + 'Your ID number' + #13 + 'Your experience');
end;

procedure TForm1.rgbCOrWClick(Sender: TObject);
begin
  rgbCOrW.color := clWhite;
end;

end.
