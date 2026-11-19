object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 445
  ClientWidth = 571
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
  object dbgLearners: TDBGrid
    Left = 8
    Top = 8
    Width = 545
    Height = 194
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object RedOutput: TRichEdit
    Left = 8
    Top = 224
    Width = 337
    Height = 213
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Zoom = 100
  end
  object btnNameSurname: TButton
    Left = 464
    Top = 222
    Width = 89
    Height = 25
    Caption = 'btnNameSurname'
    TabOrder = 2
    OnClick = btnNameSurnameClick
  end
  object btnInitialSurname: TButton
    Left = 464
    Top = 272
    Width = 89
    Height = 25
    Caption = 'btnInitialSurname'
    TabOrder = 3
    OnClick = btnInitialSurnameClick
  end
  object btnNumberOfGirls: TButton
    Left = 464
    Top = 368
    Width = 89
    Height = 25
    Caption = 'btnNumberOfGirls'
    TabOrder = 4
    OnClick = btnNumberOfGirlsClick
  end
  object btnGrade12: TButton
    Left = 464
    Top = 321
    Width = 89
    Height = 25
    Caption = 'btnGrade12'
    TabOrder = 5
    OnClick = btnGrade12Click
  end
  object btn5: TButton
    Left = 464
    Top = 412
    Width = 89
    Height = 25
    Caption = 'btn5'
    TabOrder = 6
  end
end
