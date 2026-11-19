//Zechariah Crowe
unit TestT3_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Imaging.jpeg, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    btnRun: TButton;
    redOutput: TRichEdit;
    Panel1: TPanel;
    imgLaptop: TImage;
    pnlPopularBrand: TPanel;
    btnHelp: TButton;
    procedure btnRunClick(Sender: TObject);
    procedure btnHelpClick(Sender: TObject);
    procedure populateArrays;
    function countNumBrand(sLaptopName: string): integer;
    function getMostPopular: string;
    function findLuckyNumber: integer;
   // procedure findLuckyNumber;
    function findWinner(sWinner: string): string;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  arrNames: array [1 .. 30] of string;
  arrBrand: array [1 .. 30] of string;
  arrPopularBrands: array [1 .. 3] of string = (
    'Lenovo',
    'Asus',
    'Mecer'
  );
  arrNumBrands: array [1 .. 3] of integer = (
    0,
    0,
    0
  );

implementation

{$R *.dfm}

{ TForm1 }
// 1.7
procedure TForm1.btnRunClick(Sender: TObject);
var
  iCount, iLucky: integer;
  sLaptopName, sWinner: string;
begin
  populateArrays; // call populateArrays method

  // use countNumBrand method to populate the arrNumBrands array

  for iCount := 1 to Length(arrPopularBrands) do
  begin
  sLaptopName := arrPopularBrands[iCount];
    countNumBrand(arrpopularbrands[iCount]);
    arrNumBrands[iCount] := countNumBrand(sLaptopName);
  end;
  pnlPopularBrand.Caption := getMostPopular;

  // call the getMostPopular to get the brand of the laptop and
  iLucky := findLuckyNumber;

  // display on the panel pnlPopularBrand
  sWinner := arrPopularBrands[1] + ';' + IntToStr(iLucky);

  findWinner(sWinner);
  redOutput.Lines.Add('The most popular brand was ' + arrPopularBrands[1] +
    ' with ' + IntToStr(arrNumBrands[1]) + ' votes');
    redOutput.Lines.Add(findWinner(sWinner) + ' receive a ' + arrPopularBrands[1] + ' laptop! Congratulations');
end;

function TForm1.countNumBrand(sLaptopName: string): integer;
var
  iCount, iNum: integer;
begin
  iNum := 0;
  for iCount := 1 to Length(arrBrand) do
  begin
    if sLaptopName = arrBrand[iCount] then
    begin
      inc(iNum);
    end;
  end;
  Result := iNum;
end;



function TForm1.findLuckyNumber: integer;
var
iRandom : integer;
begin
  iRandom := random(arrnumbrands[1] - 1 +1)+1;
  Result := iRandom;
end;

function TForm1.findWinner(sWinner: string): string;
var
  iPos, iCount, iNum, iLuckyNumber: integer;
  sBrand: string;

begin
  iCount := 0;
  iNum := 0;
  iPos := pos(';', sWinner);
  sBrand := copy(sWinner, 1, iPos - 1);
  Delete(sWinner, 1, iPos);
  iLuckyNumber := StrToInt(sWinner);
  repeat
    inc(iCount);
    if arrBrand[iCount] = sBrand then
    begin
      inc(iNum);
    end;
    if iNum = iLuckyNumber then
    begin
      Result := arrNames[iCount];
      inc(iNum);
    end;

  until (iCount = iLuckyNumber) OR (iCount > Length(arrBrand));
end;

function TForm1.getMostPopular: string;
var
  iOut, iIn, iTemp: integer;
  sTemp: string;
begin
  for iOut := 1 to Length(arrNumBrands) - 1 do
  begin
    for iIn := iOut + 1 to Length(arrNumBrands) do
    begin
      if arrNumBrands[iOut] < arrNumBrands[iIn] then
      begin
        iTemp := arrNumBrands[iOut];
        arrNumBrands[iOut] := arrNumBrands[iIn];
        arrNumBrands[iIn] := iTemp;

        sTemp := arrPopularBrands[iOut];
        arrPopularBrands[iOut] := arrPopularBrands[iIn];
        arrPopularBrands[iIn] := sTemp;
      end;
    end;
  end;
  Result := arrBrand[1];
end;

procedure TForm1.populateArrays;
var
  tFile: TextFile;
  sLine: string;
  iCount, iPos: integer;
begin
  AssignFile(tFile, 'Competition.txt');
  try
    reset(tFile);
  except
    ShowMessage('File does not exist');
    exit;
  end;
  iCount := 0;
  while NOT eof(tFile) do
  begin
    inc(iCount);
    Readln(tFile, sLine);
    iPos := pos('#', sLine);
    arrNames[iCount] := copy(sLine, 1, iPos - 1);
    Delete(sLine, 1, iPos);
    arrBrand[iCount] := sLine;

  end;
  ShowMessage('Populated arrays');
end;

procedure TForm1.btnHelpClick(Sender: TObject);
begin
  arrNames[1] := 'Allison';
  arrNames[2] := 'Aqeelah';
  arrNames[3] := 'Juliet';
  arrNames[4] := 'Tiffany';
  arrNames[5] := 'Ashleigh';
  arrNames[6] := 'Khanyisile';
  arrNames[7] := 'Sakhenathi';
  arrNames[8] := 'Nazlyn';
  arrNames[9] := 'Sonwabise';
  arrNames[10] := 'Tamsyn';
  arrNames[11] := 'Christel';
  arrNames[12] := 'Shannon';
  arrNames[13] := 'James';
  arrNames[14] := 'Brett';
  arrNames[15] := 'Maverick';
  arrNames[16] := 'Nicol';
  arrNames[17] := 'Danelle';
  arrNames[18] := 'Neil';
  arrNames[19] := 'Pierre-Reid';
  arrNames[20] := 'Ethan';
  arrNames[21] := 'Russouw';
  arrNames[22] := 'Alexander';
  arrNames[23] := 'Pieter';
  arrNames[24] := 'Eron';
  arrNames[25] := 'Keegan';
  arrNames[26] := 'Christiaan';
  arrNames[27] := 'Samuel';
  arrNames[28] := 'Kyle';
  arrNames[29] := 'Arrie';
  arrNames[30] := 'Willem';

  arrBrand[1] := 'Asus';
  arrBrand[2] := 'Mecer';
  arrBrand[3] := 'Lenovo';
  arrBrand[4] := 'Lenovo';
  arrBrand[5] := 'Lenovo';
  arrBrand[6] := 'Mecer';
  arrBrand[7] := 'Asus';
  arrBrand[8] := 'Mecer';
  arrBrand[9] := 'Mecer';
  arrBrand[10] := 'Asus';
  arrBrand[11] := 'Mecer';
  arrBrand[12] := 'Lenovo';
  arrBrand[13] := 'Lenovo';
  arrBrand[14] := 'Mecer';
  arrBrand[15] := 'Asus';
  arrBrand[16] := 'Mecer';
  arrBrand[17] := 'Asus';
  arrBrand[18] := 'Mecer';
  arrBrand[19] := 'Mecer';
  arrBrand[20] := 'Asus';
  arrBrand[21] := 'Lenovo';
  arrBrand[22] := 'Lenovo';
  arrBrand[23] := 'Lenovo';
  arrBrand[24] := 'Mecer';
  arrBrand[25] := 'Asus';
  arrBrand[26] := 'Mecer';
  arrBrand[27] := 'Lenovo';
  arrBrand[28] := 'Mecer';
  arrBrand[29] := 'Asus';
  arrBrand[30] := 'Mecer';

end;

end.
