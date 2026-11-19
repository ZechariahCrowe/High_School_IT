unit Ass28_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ADODB, Data.DB, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.Grids, Vcl.DBGrids;

type
  TForm1 = class(TForm)
    dbgLearners: TDBGrid;
    RedOutput: TRichEdit;
    btnNameSurname: TButton;
    btnInitialSurname: TButton;
    btnNumberOfGirls: TButton;
    btnGrade12: TButton;
    btn5: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnNameSurnameClick(Sender: TObject);
    procedure btnInitialSurnameClick(Sender: TObject);
    procedure btnGrade12Click(Sender: TObject);
    procedure btnNumberOfGirlsClick(Sender: TObject);
  private
    { Private declarations }
    procedure connect;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  tblLearners: TADOTable;
  dscLearners: TDataSource;
  dbConnect: TADOConnection;

implementation

{$R *.dfm}
{ TForm1 }

procedure TForm1.btnGrade12Click(Sender: TObject);
begin
  RedOutput.Clear;
  tblLearners.First;
  while NOT tblLearners.Eof do
  begin
    if tblLearners['Grade'] = 12 then
    begin
      RedOutput.Lines.Add(tblLearners['LearnerSurname']);
    end;
    tblLearners.Next;
  end;

end;

procedure TForm1.btnInitialSurnameClick(Sender: TObject);
var
  sName, sSurname: string;
begin
  RedOutput.Clear;
  sName := tblLearners['LearnerName'];
  sSurname := tblLearners['LearnerSurname'];
  tblLearners.First; // To go back to the first line
  while NOT tblLearners.Eof do
  begin
    sName := tblLearners['LearnerName'];
    sSurname := tblLearners['LearnerSurname'];
    RedOutput.Lines.Add(sName[1] + '.' + sSurname[1]);
    tblLearners.Next; // usually the last line in the while
  end;
end;

procedure TForm1.btnNameSurnameClick(Sender: TObject);
var
  sName, sSurname: string;
begin
  RedOutput.Clear;
  sName := tblLearners['LearnerName'];
  sSurname := tblLearners['LearnerSurname'];
  tblLearners.First; // To go back to the first line
  while NOT tblLearners.Eof do
  begin
    sName := tblLearners['LearnerName'];
    sSurname := tblLearners['LearnerSurname'];
    RedOutput.Lines.Add(sName + ' ' + sSurname);
    tblLearners.Next; // usually the last line in the while
  end;
end;

procedure TForm1.btnNumberOfGirlsClick(Sender: TObject);
var
  iNum: integer;
begin
  iNum := 0;
  RedOutput.Clear;
  tblLearners.First;
  while NOT tblLearners.Eof do
  begin
    if tblLearners['Gender'] = 'F' then
    begin
      Inc(iNum);
    end;
    tblLearners.Next;
  end;
  RedOutput.Lines.Add('Number of girls : ' + IntToStr(iNum));
end;

procedure TForm1.connect;
begin
  dbConnect := TADOConnection.Create(self);
  dbConnect.Connected := false;
  dbConnect.LoginPrompt := false;
  dbConnect.Close;
  dbConnect.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source ='
    + ExtractFilePath(ParamStr(0)) + 'Learners_DB.mdb' +
    '; Persist Security Info = False';
  dbConnect.Open;
  tblLearners := TADOTable.Create(self);
  tblLearners.Connection := dbConnect;
  tblLearners.TableName := 'tblLearners';
  // (Go back to access and check the name of your table)
  tblLearners.Open;

  dscLearners := TDataSource.Create(self);
  dscLearners.DataSet := tblLearners;
  dbgLearners.DataSource := dscLearners;

end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  connect;
end;

end.
