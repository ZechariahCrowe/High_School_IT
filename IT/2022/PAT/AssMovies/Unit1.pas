unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ADODB, DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.ComCtrls;

type
  TForm1 = class(TForm)
    btn1: TButton;
    btn2: TButton;
    btn3: TButton;
    btn4: TButton;
    btn5: TButton;
    btn6: TButton;
    btn7: TButton;
    dbgMovies: TDBGrid;
    dbgStudio: TDBGrid;
    redOutput: TRichEdit;
    btn8: TButton;
    btn9: TButton;
    btn10: TButton;
    btn11: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure btn3Click(Sender: TObject);
    procedure btn4Click(Sender: TObject);
    procedure btn5Click(Sender: TObject);
    procedure btn6Click(Sender: TObject);
    procedure btn7Click(Sender: TObject);
    procedure btn8Click(Sender: TObject);
    procedure btn9Click(Sender: TObject);
  private
    { Private declarations }
    procedure connect;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  tblMovies, tblStudios: TADOTable;
  dscMovies, dscStudios: TDataSource;
  dbConnect: TADOConnection;

implementation

{$R *.dfm}
{ TForm1 }

procedure TForm1.btn1Click(Sender: TObject);
begin
  redOutput.Clear;
  tblStudios.First;
  while not tblStudios.Eof do
  begin
    if tblStudios['Province'] <> 'California' then
    begin
      redOutput.Lines.Add(tblStudios['Full_name'])
    end;
    tblStudios.Next;
  end;
end;

procedure TForm1.btn2Click(Sender: TObject);
begin
  redOutput.Clear;
  tblStudios.First;
  while not tblStudios.Eof do
  begin
    if Pos('Picture', tblStudios['Full_name']) > 0 then
    begin
      redOutput.Lines.Add(tblStudios['City'] + #9 + tblStudios['Full_name'])
    end;
    tblStudios.Next;
  end;
end;

procedure TForm1.btn3Click(Sender: TObject);

begin
  // Display all the superhero and fantasy movies
  redOutput.Clear;
  tblMovies.First;
  while NOT tblMovies.Eof do
  begin
    if (tblMovies['genre'] = 'Superhero') OR (tblMovies['genre'] = 'Fantasy')
    then
    begin

      redOutput.Lines.Add(tblMovies['title']);
    end;

    tblMovies.Next;
  end;
end;

procedure TForm1.btn4Click(Sender: TObject);
var
  rAverage: real;
  iCount, iSum: integer;
begin
  // Get average score of all superhero movies
  iCount := 0;
  iSum := 0;
  redOutput.Clear;
  tblMovies.First;
  while not tblMovies.Eof do
  begin
    if tblMovies['genre'] = 'Superhero' then
    begin
      Inc(iCount);
      iSum := iSum + tblMovies['score'];
    end;
    tblMovies.Next;
  end;
  rAverage := iSum / iCount;
  redOutput.Lines.Add('Average score of Superhero movies : ' +
    FloatToStrF(rAverage, ffFixed, 8, 2));

end;

procedure TForm1.btn5Click(Sender: TObject);
var

  iNum, iInput: integer;
begin
  // use an input box and input a studio ID
  // Count the number of movies from that studio
  redOutput.Clear;
  iNum := 0;
  iInput := strToINt(InputBox('Input', 'Enter Studio ID', ''));
  tblMovies.First;
  while NOT tblMovies.Eof do
  begin
    if iInput = tblMovies['studio_id'] then
    begin
      Inc(iNum);
    end;
    tblMovies.Next;
  end;
  redOutput.Lines.Add('Number of movies from that studio: ' + IntToStr(iNum));

end;

procedure TForm1.btn6Click(Sender: TObject);
var
  sMovie: string;
  rHighest: real;
begin
  // Display the movie with the highest income
  redOutput.Clear;
  rHighest := 0;
  tblMovies.First;
  while NOT tblMovies.Eof do
  begin
    if tblMovies['income'] > rHighest then
    begin
      rHighest := tblMovies['income'];
      sMovie := tblMovies['title'];
      // insert, update and delete - maintain queries
    end;
    tblMovies.Next;
  end;
  redOutput.Lines.Add('Highest income : ' + sMovie);

end;

procedure TForm1.btn7Click(Sender: TObject);
begin
  // Insert new studio
  tblStudios.Append;
  { or
    tblStudios.last;
    tblStudios.Insert }
  tblStudios['Studio_ID'] := 13;
  tblStudios['Name'] := 'X';
  tblStudios['Full_name'] := 'Y';
  tblStudios['City'] := 'Z';
  tblStudios['Province'] := 'A';
  tblStudios['Country'] := 'B';
  tblStudios.Post;
end;

procedure TForm1.btn8Click(Sender: TObject);
begin
  // Delete a studio
  tblStudios.First;
  while not tblStudios.Eof do
  begin
    if tblStudios['name'] = 'X' then
    begin
      tblStudios.Delete;
    end
    else
    begin
      tblStudios.Next;
    end;
  end;
end;

procedure TForm1.btn9Click(Sender: TObject);
begin
  // Update a studio - The score of all action movies must be increased by 1         //changes information in a field
  tblMovies.First;
  while not tblMovies.Eof do
  begin
    if tblMovies['genre'] = 'Action' then
    begin
      tblMovies.Edit;
      tblMovies['score'] := tblMovies['score'] -1;
      tblMovies.Post;
    end;
    tblMovies.Next;
  end;
end;

procedure TForm1.connect;
begin
  dbConnect := TADOConnection.Create(self);
  dbConnect.Connected := false;
  dbConnect.LoginPrompt := false;
  dbConnect.Close;
  dbConnect.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source ='
    + ExtractFilePath(ParamStr(0)) + 'Movies.mdb' +
    ';Persist Security Info = False';
  dbConnect.Open;

  tblMovies := TADOTable.Create(self);
  tblMovies.Connection := dbConnect;
  tblMovies.TableName := 'tblMovies';
  // (Go back to access and check the name of your table)
  tblMovies.Open;

  tblStudios := TADOTable.Create(self);
  tblStudios.Connection := dbConnect;
  tblStudios.TableName := 'tblStudios';
  // (Go back to access and check the name of your table)
  tblStudios.Open;

  dscMovies := TDataSource.Create(self);
  dscMovies.DataSet := tblMovies;

  dscStudios := TDataSource.Create(self);
  dscStudios.DataSet := tblStudios;

  dbgMovies.DataSource := dscMovies;

  dbgStudio.DataSource := dscStudios;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  connect;
end;

end.
