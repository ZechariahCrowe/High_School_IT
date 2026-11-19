object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 530
  ClientWidth = 656
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object dbgMovies: TDBGrid
    Left = 24
    Top = 8
    Width = 569
    Height = 129
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object dbgStudio: TDBGrid
    Left = 24
    Top = 168
    Width = 569
    Height = 137
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object btn1: TButton
    Left = 24
    Top = 311
    Width = 75
    Height = 25
    Caption = 'btn1'
    TabOrder = 2
    OnClick = btn1Click
  end
  object btn2: TButton
    Left = 144
    Top = 311
    Width = 75
    Height = 25
    Caption = 'btn2'
    TabOrder = 3
    OnClick = btn2Click
  end
  object btn3: TButton
    Left = 264
    Top = 311
    Width = 75
    Height = 25
    Caption = 'btn3'
    TabOrder = 4
    OnClick = btn3Click
  end
  object btn4: TButton
    Left = 384
    Top = 311
    Width = 75
    Height = 25
    Caption = 'btn4'
    TabOrder = 5
    OnClick = btn4Click
  end
  object btn5: TButton
    Left = 504
    Top = 311
    Width = 75
    Height = 25
    Caption = 'btn5'
    TabOrder = 6
    OnClick = btn5Click
  end
  object btn6: TButton
    Left = 24
    Top = 359
    Width = 75
    Height = 25
    Caption = 'btn6'
    TabOrder = 7
    OnClick = btn6Click
  end
  object btn7: TButton
    Left = 144
    Top = 359
    Width = 75
    Height = 25
    Caption = 'btn7'
    TabOrder = 8
    OnClick = btn7Click
  end
  object redOutput: TRichEdit
    Left = 24
    Top = 400
    Width = 585
    Height = 113
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 9
    Zoom = 100
  end
  object btn8: TButton
    Left = 264
    Top = 359
    Width = 75
    Height = 25
    Caption = 'btn8'
    TabOrder = 10
    OnClick = btn8Click
  end
  object btn9: TButton
    Left = 384
    Top = 359
    Width = 75
    Height = 25
    Caption = 'btn9'
    TabOrder = 11
    OnClick = btn9Click
  end
  object btn10: TButton
    Left = 504
    Top = 359
    Width = 75
    Height = 25
    Caption = 'btn10'
    TabOrder = 12
  end
  object btn11: TButton
    Left = 597
    Top = 334
    Width = 51
    Height = 60
    Caption = 'btn11'
    TabOrder = 13
  end
end
