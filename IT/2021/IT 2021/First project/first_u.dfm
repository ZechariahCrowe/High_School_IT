object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 612
  ClientWidth = 656
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  TextHeight = 13
  object pnlBack: TPanel
    Left = 8
    Top = 8
    Width = 289
    Height = 561
    TabOrder = 0
    object lblHeading: TLabel
      Left = 32
      Top = 48
      Width = 212
      Height = 26
      Caption = 'Worcester Gimnasium'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = 'Microsoft YaHei'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblInstruction: TLabel
      Left = 48
      Top = 96
      Width = 185
      Height = 13
      Caption = 'Please enter the following information:'
    end
    object lblNameSurname: TLabel
      Left = 48
      Top = 136
      Width = 96
      Height = 13
      Caption = 'Name and surname:'
    end
    object lblGrade: TLabel
      Left = 32
      Top = 216
      Width = 33
      Height = 13
      Caption = 'Grade:'
    end
    object lblAge: TLabel
      Left = 32
      Top = 256
      Width = 23
      Height = 13
      Caption = 'Age:'
    end
    object edtNameSurname: TEdit
      Left = 32
      Top = 168
      Width = 121
      Height = 21
      TabOrder = 0
    end
    object cmbGrade: TComboBox
      Left = 144
      Top = 213
      Width = 121
      Height = 21
      ItemIndex = 0
      TabOrder = 1
      Text = '8'
      Items.Strings = (
        '8'
        '9'
        '10'
        '11'
        '12')
    end
    object spnAge: TSpinEdit
      Left = 144
      Top = 253
      Width = 121
      Height = 22
      MaxValue = 20
      MinValue = 13
      TabOrder = 2
      Value = 13
    end
  end
  object pnlSecond: TPanel
    Left = 312
    Top = 8
    Width = 273
    Height = 561
    TabOrder = 1
    object redOutput: TRichEdit
      Left = 32
      Top = 213
      Width = 201
      Height = 140
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object btnAccept: TButton
      Left = 64
      Top = 400
      Width = 137
      Height = 25
      Caption = 'Accept'
      TabOrder = 1
      OnClick = btnAcceptClick
    end
  end
end
