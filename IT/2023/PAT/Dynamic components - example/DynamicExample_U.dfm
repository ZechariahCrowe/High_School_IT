object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 394
  ClientWidth = 684
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object rgbComponents: TRadioGroup
    Left = 24
    Top = 24
    Width = 185
    Height = 129
    Caption = 'Dynamic components'
    Items.Strings = (
      'Label'
      'Button'
      'Image')
    TabOrder = 0
    OnClick = rgbComponentsClick
  end
end
