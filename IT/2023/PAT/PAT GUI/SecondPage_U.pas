unit SecondPage_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.StdCtrls;

type
  Tfrm2 = class(TForm)
    imgMainMenu: TImage;
    pnlMainMenu: TPanel;
    btnExit: TButton;
    imgWhite: TImage;
    lblSignUp: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm2: Tfrm2;

implementation

{$R *.dfm}

end.
