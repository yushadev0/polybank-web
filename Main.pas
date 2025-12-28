unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, uniGUITypes, uniGUIAbstractClasses,
  uniGUIClasses, uniGUIRegClasses, uniGUIForm, uniButton, uniEdit,
  uniGUIBaseClasses, uniScrollBox, uniLabel, uniPanel,
  System.Generics.Collections,
  uniMultiItem, uniListBox, uniBitBtn, Math, uniTimer;

type

  TMainForm = class(TUniForm)
    UniEdit1: TUniEdit;
    UniButton1: TUniButton;
    KullaniciAdiListe: TUniListBox;
    BakiyeListe: TUniListBox;
    UniScrollBox1: TUniScrollBox;
    UniBitBtn1: TUniBitBtn;
    UniPanel1: TUniPanel;
    UniLabel1: TUniLabel;
    UniLabel2: TUniLabel;
    UniButton2: TUniButton;
    UniButton3: TUniButton;
    UniNumberEdit1: TUniNumberEdit;
    UniButton4: TUniButton;
    UniButton5: TUniButton;
    UniButton6: TUniButton;
    UniButton7: TUniButton;
    UniButton8: TUniButton;
    UniButton9: TUniButton;
    UniButton10: TUniButton;
    UniButton11: TUniButton;
    UniButton12: TUniButton;
    UniLabel3: TUniLabel;
    procedure UniFormCreate(Sender: TObject);
    procedure UniButton1Click(Sender: TObject);
    procedure UniBitBtn1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure UniButton2Click(Sender: TObject);
    procedure UniButton3Click(Sender: TObject);
    procedure UniNumberEdit1Change(Sender: TObject);
    procedure UniButton12Click(Sender: TObject);
    procedure UniButton11Click(Sender: TObject);
    procedure UniButton10Click(Sender: TObject);
    procedure UniButton9Click(Sender: TObject);
    procedure UniButton8Click(Sender: TObject);
    procedure UniButton7Click(Sender: TObject);
    procedure UniButton6Click(Sender: TObject);
    procedure UniButton5Click(Sender: TObject);
    procedure UniButton4Click(Sender: TObject);
  private
  public
    FPanelCount: Integer;
    Button1List: TList<TUniButton>;
    Button2List: TList<TUniButton>;
    Label2List: TList<TUniLabel>;
    BankaBakiye, Panel1Bakiye, Panel2Bakiye: Integer;
  end;

function MainForm: TMainForm;

implementation

{$R *.dfm}

uses
  uniGUIVars, MainModule, uniGUIApplication;

{ TMainForm }

procedure TMainForm.UniBitBtn1Click(Sender: TObject);
var
  Panel: TUniPanel;
  Label1, Label2: TUniLabel;
  Button1, Button2: TUniButton;
  PanelHeight: Integer;
  Margin: Integer;
begin
  PanelHeight := 60; // Panel yüksekliği
  Margin := 10; // Paneller arası boşluk

  // Panel oluştur
  Panel := TUniPanel.Create(Self);
  Panel.Parent := UniScrollBox1;
  Panel.Width := 300;
  Panel.Height := PanelHeight;
  Panel.Top := FPanelCount * (PanelHeight + Margin);
  Panel.Left := 10;
  Panel.Caption := '';
  Panel.BorderStyle := ubsDefault; // Kenarlık
  Panel.Color := clWindow;
  Panel.Hint := IntToStr(FPanelCount + 1);

  // Label oluştur
  Label1 := TUniLabel.Create(Self);
  Label1.Parent := Panel;
  Label1.Caption := KullaniciAdiListe.Items[FPanelCount + 1];
  Label1.Top := Round((Panel.Height - Label1.Height) / 2 - 3);
  Label1.Left := 10;

  Label1.Font.Size := 7;
  Label1.Font.Height := -20;
  Label1.Font.Style := [fsBold];

  Label2 := TUniLabel.Create(Self);
  Label2.Parent := Panel;
  Label2.Caption := BakiyeListe.Items[FPanelCount + 1] + '₺';
  Label2.Top := Round((Panel.Height - Label2.Height) / 2 + 3);
  Label2.TextConversion := txtHTML;
  Label2.Left := Label1.Left + 120;

  Label2.Font.Size := 7;
  Label2.Font.Height := -15;
  Label2.Alignment := taRightJustify;
  Label2List.Add(Label2);

  // Button1 oluştur
  Button1 := TUniButton.Create(Self);
  Button1.Parent := Panel;
  Button1.Caption :=
    '<p style="text-align:center;color:#2df213;"><span style="font-size:22px;"><strong>'
    + '+' + '</strong></span></p>';
  Button1.Width := 50;
  Button1.Top := Label1.Top;
  Button1.Align := alRight;

  Button1.AlignWithMargins := True;
  Button1.Margins.Bottom := 5;
  Button1.Margins.Left := 5;
  Button1.Margins.Right := 5;
  Button1.Margins.Top := 5;
  Button1List.Add(Button1);
  Button1.OnClick := Button1Click;
  Button1.Hint := IntToStr(FPanelCount + 1);

  // Button2 oluştur
  Button2 := TUniButton.Create(Self);
  Button2.Parent := Panel;
  Button2.Caption :=
    '<p style="text-align:center;color:#f71414;"><span style="font-size:22px;"><strong>'
    + '-' + '</strong></span></p>';
  Button2.Width := 50;
  Button2.Top := Label1.Top;
  Button2.Align := alRight;
  Button2.AlignWithMargins := True;
  Button2.Margins.Bottom := 5;
  Button2.Margins.Left := 5;
  Button2.Margins.Right := 5;
  Button2.Margins.Top := 5;
  Button2List.Add(Button2);
  Button2.OnClick := Button2Click;
  Button2.Hint := IntToStr(FPanelCount + 1);

  // Sayaç artır
  Inc(FPanelCount);
end;

procedure TMainForm.Button1Click(Sender: TObject);
var
  Btn: TUniButton;
begin
  for Btn in Button1List do
  begin
    Btn.Enabled := True; // Hepsini aktif et
    (Sender as TUniButton).Enabled := False; // Sadece tıklananı pasif yap
  end;

end;

procedure TMainForm.Button2Click(Sender: TObject);
var
  Btn: TUniButton;
begin
  for Btn in Button2List do
    Btn.Enabled := True;
  (Sender as TUniButton).Enabled := False;
end;

procedure TMainForm.UniButton10Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 500;
end;

procedure TMainForm.UniButton11Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 1000;
end;

procedure TMainForm.UniButton12Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 5000;
end;

procedure TMainForm.UniButton1Click(Sender: TObject);
begin

  if UniEdit1.Text = '' then
  begin
    UniSession.AddJS('Swal.fire({' + '  title: "Uyarı",' +
      '  text: "Lütfen bir isim yazınız.",' + '  icon: "warning",' +
      '  confirmButtonText: "Tamam",' + 'didOpen: () => {' +
      ' document.querySelector(''.swal2-container'').style.zIndex = 99999;' +
      '}' + '});');
  end
  else
  begin
    KullaniciAdiListe.Items.Add(UniEdit1.Text);
    BakiyeListe.Items.Add('15000');
    UniBitBtn1Click(Self);

    UniEdit1.Text := '';
  end;

end;

procedure TMainForm.UniButton2Click(Sender: TObject);
var
  Btn: TUniButton;
begin
  for Btn in Button1List do
    Btn.Enabled := True; // Hepsini aktif et
  (Sender as TUniButton).Enabled := False;
end;

procedure TMainForm.UniButton3Click(Sender: TObject);
var
  Btn: TUniButton;
begin
  for Btn in Button2List do
    Btn.Enabled := True; // Hepsini aktif et
  (Sender as TUniButton).Enabled := False;
end;

procedure TMainForm.UniButton4Click(Sender: TObject);
var
  Btn: TUniButton;
  DisabledButtonInfo1, DisabledButtonInfo2: string;
  ArtiIndex, EksiIndex, IslemTutari: Integer;
  Bakiye, i, MaxIndex: Integer;
begin
  IslemTutari := Trunc(UniNumberEdit1.Value);
  DisabledButtonInfo1 := '';
  DisabledButtonInfo2 := '';

  // Buton1 grubunda pasif olanlar
  for Btn in Button1List do
    if not Btn.Enabled then
      DisabledButtonInfo1 := DisabledButtonInfo1 + Btn.Hint;

  // Buton2 grubunda pasif olanlar
  for Btn in Button2List do
    if not Btn.Enabled then
      DisabledButtonInfo2 := DisabledButtonInfo2 + Btn.Hint;

  // Eğer hiç pasif buton yoksa
  if DisabledButtonInfo1 = '' then
    DisabledButtonInfo1 := '-1';

  if DisabledButtonInfo2 = '' then
    DisabledButtonInfo2 := '-1';

  ArtiIndex := StrToInt(DisabledButtonInfo1); // Artı butonla seçilen
  EksiIndex := StrToInt(DisabledButtonInfo2); // Eksi butonla seçilen

  if (EksiIndex >= 0) and (EksiIndex < BakiyeListe.Items.Count) then
  begin
    Bakiye := StrToIntDef(BakiyeListe.Items[EksiIndex], 0);
    BakiyeListe.Items[EksiIndex] := IntToStr(Bakiye - IslemTutari);
  end;

  // Artı kullanıcı seçiliyse → bakiyesine ekle
  if (ArtiIndex >= 0) and (ArtiIndex < BakiyeListe.Items.Count) then
  begin
    Bakiye := StrToIntDef(BakiyeListe.Items[ArtiIndex], 0);
    BakiyeListe.Items[ArtiIndex] := IntToStr(Bakiye + IslemTutari);
  end;

  MaxIndex := Min(BakiyeListe.Items.Count, Label2List.Count);
  // her ihtimale karşı

  for i := 1 to Min(BakiyeListe.Items.Count - 1, Label2List.Count) do
  begin
    TUniLabel(Label2List[i - 1]).Caption := BakiyeListe.Items[i] + '₺';
  end;

  UniNumberEdit1.Value := 0;

end;

procedure TMainForm.UniButton5Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 10;
end;

procedure TMainForm.UniButton6Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 20;
end;

procedure TMainForm.UniButton7Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 50;
end;

procedure TMainForm.UniButton8Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 100;
end;

procedure TMainForm.UniButton9Click(Sender: TObject);
begin
  UniNumberEdit1.Value := UniNumberEdit1.Value + 200;
end;

procedure TMainForm.UniFormCreate(Sender: TObject);
begin
  KullaniciAdiListe.Items.Add('Banka');
  BakiyeListe.Items.Add('99999999');

  BankaBakiye := StrToInt(BakiyeListe.Items[0]);

  FPanelCount := 0;
  Button1List := TList<TUniButton>.Create;
  Button2List := TList<TUniButton>.Create;
  Label2List := TList<TUniLabel>.Create;

  Button1List.Add(UniButton2);
  Button2List.Add(UniButton3);
  UniButton4.Caption := '<i class="fa-solid fa-right-left"></i>';

end;

procedure TMainForm.UniNumberEdit1Change(Sender: TObject);
begin
  if UniNumberEdit1.Value = -1 then
  begin
    UniNumberEdit1.Value := 0;
  end;
end;

function MainForm: TMainForm;
begin
  Result := TMainForm(UniMainModule.GetFormInstance(TMainForm));
end;

initialization

RegisterAppFormClass(TMainForm);

end.
