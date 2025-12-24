object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 398
  ClientWidth = 391
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object lblLength: TLabel
    Left = 260
    Top = 66
    Width = 93
    Height = 15
    Caption = 'Password Length:'
  end
  object lblStrength: TLabel
    Left = 24
    Top = 172
    Width = 100
    Height = 15
    Caption = 'Password strength:'
  end
  object edtPassword: TEdit
    Left = 24
    Top = 24
    Width = 329
    Height = 23
    TabOrder = 0
  end
  object chkUpper: TCheckBox
    Left = 24
    Top = 66
    Width = 137
    Height = 17
    Caption = 'Uppercase characters'
    Checked = True
    State = cbChecked
    TabOrder = 1
  end
  object chkLower: TCheckBox
    Left = 24
    Top = 89
    Width = 137
    Height = 17
    Caption = 'Lowercase characters'
    Checked = True
    State = cbChecked
    TabOrder = 2
  end
  object chkDigits: TCheckBox
    Left = 24
    Top = 112
    Width = 161
    Height = 17
    Caption = 'Include digit numbers'
    Checked = True
    State = cbChecked
    TabOrder = 3
  end
  object chkSymbols: TCheckBox
    Left = 24
    Top = 135
    Width = 97
    Height = 17
    Caption = 'Include symbols'
    TabOrder = 4
  end
  object btnGenerate: TButton
    Left = 24
    Top = 354
    Width = 100
    Height = 25
    Caption = 'Generate '
    TabOrder = 5
    OnClick = btnGenerateClick
  end
  object btnCopy: TButton
    Left = 310
    Top = 354
    Width = 59
    Height = 25
    Caption = 'Copy'
    TabOrder = 6
    OnClick = btnCopyClick
  end
  object btnHistory: TButton
    Left = 146
    Top = 354
    Width = 75
    Height = 25
    Caption = 'View history'
    TabOrder = 7
    OnClick = btnHistoryClick
  end
  object btnSave: TButton
    Left = 227
    Top = 354
    Width = 77
    Height = 25
    Caption = 'Save to file'
    TabOrder = 8
    OnClick = btnSaveClick
  end
  object ProgressBar1: TProgressBar
    Left = 203
    Top = 172
    Width = 150
    Height = 15
    TabOrder = 9
  end
  object memHistory: TMemo
    Left = 24
    Top = 193
    Width = 329
    Height = 148
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 10
  end
  object edtLength: TSpinEdit
    Left = 260
    Top = 87
    Width = 91
    Height = 24
    MaxValue = 100
    MinValue = 6
    TabOrder = 11
    Value = 6
  end
  object tmrClearClipboard: TTimer
    Left = 192
    Top = 112
  end
end
