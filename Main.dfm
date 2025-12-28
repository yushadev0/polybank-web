object MainForm: TMainForm
  Left = 0
  Top = 0
  ClientHeight = 650
  ClientWidth = 344
  Caption = 'MainForm'
  BorderStyle = bsNone
  OldCreateOrder = False
  MonitoredKeys.Keys = <>
  OnCreate = UniFormCreate
  TextHeight = 15
  object UniEdit1: TUniEdit
    Left = 8
    Top = 600
    Width = 247
    Height = 42
    Hint = ''
    Text = ''
    ParentFont = False
    Font.Height = -23
    TabOrder = 0
    EmptyText = #304'sim Giriniz...'
  end
  object UniButton1: TUniButton
    Left = 261
    Top = 600
    Width = 75
    Height = 42
    Hint = ''
    Caption = 'Ekle'
    ParentFont = False
    Font.Height = -20
    TabOrder = 1
    OnClick = UniButton1Click
  end
  object KullaniciAdiListe: TUniListBox
    Left = 416
    Top = 72
    Width = 193
    Height = 529
    Hint = ''
    Visible = False
    TabOrder = 2
  end
  object BakiyeListe: TUniListBox
    Left = 615
    Top = 72
    Width = 154
    Height = 529
    Hint = ''
    Visible = False
    TabOrder = 3
  end
  object UniScrollBox1: TUniScrollBox
    Left = 8
    Top = 304
    Width = 328
    Height = 281
    Hint = ''
    TabOrder = 4
    ScrollDirection = sdVertical
  end
  object UniBitBtn1: TUniBitBtn
    Left = 8
    Top = 0
    Width = 75
    Height = 25
    Hint = ''
    Visible = False
    Caption = 'Panel Olu'#351'tur'
    ParentFont = False
    Font.Style = [fsBold]
    TabOrder = 5
    OnClick = UniBitBtn1Click
  end
  object UniPanel1: TUniPanel
    Left = 8
    Top = 238
    Width = 328
    Height = 60
    Hint = ''
    TabOrder = 6
    Caption = ''
    object UniLabel1: TUniLabel
      Left = 15
      Top = 9
      Width = 86
      Height = 41
      Hint = ''
      Alignment = taCenter
      Caption = 'Banka'
      ParentFont = False
      Font.Height = -30
      Font.Style = [fsBold]
      TabOrder = 1
    end
    object UniLabel2: TUniLabel
      Left = 156
      Top = -2
      Width = 35
      Height = 59
      Hint = ''
      Caption = #8734
      ParentFont = False
      Font.Height = -43
      Font.Style = [fsBold]
      TabOrder = 2
    end
    object UniButton2: TUniButton
      AlignWithMargins = True
      Left = 212
      Top = 4
      Width = 50
      Height = 50
      Hint = ''
      Margins.Left = 5
      Margins.Right = 5
      Margins.Bottom = 5
      Caption = '+'
      Align = alRight
      ParentFont = False
      Font.Color = clLime
      Font.Height = -27
      Font.Style = [fsBold]
      TabOrder = 3
      OnClick = UniButton2Click
      ExplicitLeft = 234
    end
    object UniButton3: TUniButton
      AlignWithMargins = True
      Left = 272
      Top = 4
      Width = 50
      Height = 50
      Hint = ''
      Margins.Left = 5
      Margins.Right = 5
      Margins.Bottom = 5
      Caption = '-'
      Align = alRight
      ParentFont = False
      Font.Color = clRed
      Font.Height = -27
      Font.Style = [fsBold]
      TabOrder = 4
      OnClick = UniButton3Click
      ExplicitLeft = 294
    end
  end
  object UniNumberEdit1: TUniNumberEdit
    Left = 11
    Top = 64
    Width = 233
    Height = 49
    Hint = ''
    ParentFont = False
    Font.Height = -27
    Font.Style = [fsBold]
    TabOrder = 7
    ClientEvents.ExtEvents.Strings = (
      
        'afterrender=function afterrender(sender, eOpts)'#13#10'{'#13#10'  sender.inp' +
        'utEl.dom.setAttribute('#39'inputmode'#39', '#39'numeric'#39');'#13#10'  sender.inputEl' +
        '.dom.setAttribute('#39'pattern'#39', '#39'[0-9]*'#39');'#13#10'}')
    DecimalSeparator = '.'
    OnChange = UniNumberEdit1Change
  end
  object UniButton4: TUniButton
    Left = 250
    Top = 64
    Width = 75
    Height = 49
    Hint = ''
    Caption = 'UniButton4'
    ParentFont = False
    Font.Height = -23
    TabOrder = 8
    OnClick = UniButton4Click
  end
  object UniButton5: TUniButton
    Left = 11
    Top = 119
    Width = 75
    Height = 49
    Hint = ''
    Caption = '10'
    ParentFont = False
    Font.Height = -20
    TabOrder = 9
    OnClick = UniButton5Click
  end
  object UniButton6: TUniButton
    Left = 92
    Top = 119
    Width = 75
    Height = 49
    Hint = ''
    Caption = '20'
    ParentFont = False
    Font.Height = -20
    TabOrder = 10
    OnClick = UniButton6Click
  end
  object UniButton7: TUniButton
    Left = 173
    Top = 119
    Width = 71
    Height = 49
    Hint = ''
    Caption = '50'
    ParentFont = False
    Font.Height = -20
    TabOrder = 11
    OnClick = UniButton7Click
  end
  object UniButton8: TUniButton
    Left = 250
    Top = 119
    Width = 75
    Height = 49
    Hint = ''
    Caption = '100'
    ParentFont = False
    Font.Height = -20
    TabOrder = 12
    OnClick = UniButton8Click
  end
  object UniButton9: TUniButton
    Left = 11
    Top = 174
    Width = 75
    Height = 49
    Hint = ''
    Caption = '200'
    ParentFont = False
    Font.Height = -20
    TabOrder = 13
    OnClick = UniButton9Click
  end
  object UniButton10: TUniButton
    Left = 92
    Top = 174
    Width = 75
    Height = 49
    Hint = ''
    Caption = '500'
    ParentFont = False
    Font.Height = -20
    TabOrder = 14
    OnClick = UniButton10Click
  end
  object UniButton11: TUniButton
    Left = 173
    Top = 174
    Width = 71
    Height = 49
    Hint = ''
    Caption = '1000'
    ParentFont = False
    Font.Height = -20
    TabOrder = 15
    OnClick = UniButton11Click
  end
  object UniButton12: TUniButton
    Left = 250
    Top = 174
    Width = 75
    Height = 49
    Hint = ''
    Caption = '5000'
    ParentFont = False
    Font.Height = -20
    TabOrder = 16
    OnClick = UniButton12Click
  end
  object UniLabel3: TUniLabel
    AlignWithMargins = True
    Left = 3
    Top = 15
    Width = 338
    Height = 41
    Hint = ''
    Margins.Top = 15
    Alignment = taCenter
    AutoSize = False
    Caption = 'PolyBank Web'
    Align = alTop
    ParentFont = False
    Font.Height = -30
    Font.Style = [fsBold]
    TabOrder = 17
    ExplicitLeft = 8
    ExplicitTop = 64
    ExplicitWidth = 344
  end
end
