unit DynamicExample_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, jpeg,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm2 = class(TForm)
    rgbComponents: TRadioGroup;
    procedure rgbComponentsClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure MyProcedure(Sender:TObject);
  end;

var
  Form2: TForm2;
  lblDynamic: TLabel;
  btnDynamic: TButton;
  imgDynamic: TImage;

implementation

{$R *.dfm}

procedure TForm2.MyProcedure(Sender: TObject);
var
  iNum1, iNum2, iSum : integer;
begin
   iNum1 := StrToInt(InputBox('Input','Enter number 1:',''));
   iNum2 := StrToInt(InputBox('Input','Enter number 2:',''));
   iSum := iNum1 +iNum2;
   // will only display on the label if option 1 was selected previously
   lblDynamic.Caption := IntToStr(iSum);
end;

procedure TForm2.rgbComponentsClick(Sender: TObject);
var
  iRand: integer;
begin
  if rgbComponents.ItemIndex = 0 then
  begin
    lblDynamic := TLabel.Create(self);
    lblDynamic.Parent := self;
    lblDynamic.Top := 50;
    lblDynamic.Left := 250;
    lblDynamic.Width := 100;
    lblDynamic.Height := 20;
    lblDynamic.Caption := 'My message';
    lblDynamic.Font.Color := clBlue;
    lblDynamic.Font.Size := 16;

  end;
  if rgbComponents.ItemIndex = 1 then
  begin
    btnDynamic := TButton.Create(self);
    btnDynamic.Parent := self;
    btnDynamic.Top := 100;
    btnDynamic.Left := 250;
    btnDynamic.Width := 150;
    btnDynamic.Height := 40;
    btnDynamic.Caption := 'My button';
    btnDynamic.Font.Size := 16;
    btnDynamic.OnClick := MyProcedure;
  end;
  if rgbComponents.ItemIndex = 2 then
  begin
    imgDynamic := TImage.Create(self);
    imgDynamic.Parent := self;
    imgDynamic.Top := 150;
    imgDynamic.Left := 250;
    imgDynamic.Width := 200;
    imgDynamic.Height := 200;
    iRand := random(3 - 1 + 1) + 1;
    imgDynamic.Picture.LoadFromFile('Foto' + IntToStr(iRand) + '.jpg');
    imgDynamic.Stretch := true;
  end;
end;

end.
