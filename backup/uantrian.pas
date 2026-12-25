unit uAntrian;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  MMSystem, StrUtils;

type


  { TForm1 }

  TForm1 = class(TForm)
    Edit1: TEdit;
    Image1: TImage;
    Image10: TImage;
    Image11: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Image5: TImage;
    Image6: TImage;
    Image7: TImage;
    Image8: TImage;
    Image9: TImage;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    procedure Edit1KeyPress(Sender: TObject; var Key: char);
    procedure FormActivate(Sender: TObject);
    procedure Image10Click(Sender: TObject);
    procedure Image8Click(Sender: TObject);
    procedure Image9Click(Sender: TObject);
    procedure keluar;
    procedure Label3Click(Sender: TObject);
    procedure Label4Click(Sender: TObject);
    procedure Label5Click(Sender: TObject);
    procedure panggilUlang;
    procedure setAntrianManual;
    procedure panggilSelanjutnya;
    procedure Image6Click(Sender: TObject);
    procedure Image7Click(Sender: TObject);
    procedure Label6Click(Sender: TObject);
private

 public

  end;

var
  Form1: TForm1;
  nilai : String;

implementation

{$R *.lfm}

function Terbilang(x:Integer): string;

  function Bilang(x:Integer): string;
  begin
    //
    case x of
      //0 : Result := 'nol';
      1 : Result := 'satu';
      2 : Result := 'dua';
      3 : Result := 'tiga';
      4 : Result := 'empat';
      5 : Result := 'lima';
      6 : Result := 'enam';
      7 : Result := 'tujuh';
      8 : Result := 'delapan';
      9 : Result := 'sembilan';
      10 : Result := 'sepuluh';
      11 : Result := 'sebelas';
    end;
  end;

begin
  //
  if x < 12 then
    //Result := ' ' + Bilang(x);
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Bilang(x)+'.wav'), 0, SND_FILENAME);
    end
  else if x < 20 then
    //Result := Terbilang(x-10) + ' Belas'
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x-10)+'.wav'), 0, snd_Async);
      PlaySound(PChar('D:\Antrian\audioWomanWav\belas.wav'), 0, SND_FILENAME);
    end
  else if x < 100 then
    //Result := Terbilang(x div 10) + ' Puluh' + Terbilang(x mod 10)
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x div 10)+'.wav'), 0, snd_Async);
      PlaySound(PChar('D:\Antrian\audioWomanWav\puluh.wav'), 0, SND_FILENAME);
        PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x mod 10)+'.wav'), 0, snd_Async);
    end
  else if x < 200 then
    //Result := ' Seratus' + Terbilang(x-100)
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\seratus.wav'), 0, SND_FILENAME);
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x-100)+'.wav'), 0, SND_FILENAME);
    end
  else if x < 1000 then
    //Result := Terbilang(x div 100) + ' Ratus' + Terbilang(x mod 100)
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x div 100)+'.wav'), 0, snd_Async);
      PlaySound(PChar('D:\Antrian\audioWomanWav\ratus.wav'), 0, SND_FILENAME);
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x mod 100)+'.wav'), 0, snd_Async);
    end
  else if x < 2000 then
    //Result := ' Seribu' + Terbilang(x - 1000)
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\seribu.wav'), 0, SND_FILENAME);
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x - 1000)+'.wav'), 0, SND_FILENAME);
    end
  else if x < 1000000 then
    //Result := Terbilang(x div 1000) + ' Ribu' + Terbilang(x mod 1000)
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x div 1000)+'.wav'), 0, snd_Async);
      PlaySound(PChar('D:\Antrian\audioWomanWav\ribu.wav'), 0, SND_FILENAME);
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x mod 1000)+'.wav'), 0, snd_Async);
    end
  else if x < 1000000000 then
    //Result := Terbilang(x div 1000000) + ' Juta' + Terbilang(x mod 1000000)
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x div 1000000)+'.wav'), 0, snd_Async);
      PlaySound(PChar('D:\Antrian\audioWomanWav\juta.wav'), 0, SND_FILENAME);
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x mod 1000000)+'.wav'), 0, snd_Async);
    end
  else
    //Result := Terbilang(x div 1000000000) + ' Milyar' + Terbilang(x mod 1000000000)
    begin
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x div 1000000000)+'.wav'), 0, snd_Async);
      PlaySound(PChar('D:\Antrian\audioWomanWav\milyar.wav'), 0, SND_FILENAME);
      PlaySound(PChar('D:\Antrian\audioWomanWav\'+Terbilang(x mod 1000000000)+'.wav'), 0, snd_Async);
    end
end;

{ TForm1 }

procedure TForm1.keluar;
begin
   Application.Terminate;
end;

procedure TForm1.Label3Click(Sender: TObject);
begin
  setAntrianManual;
end;

procedure TForm1.Label4Click(Sender: TObject);
begin
  panggilSelanjutnya;
end;

procedure TForm1.Label5Click(Sender: TObject);
begin
  panggilUlang;
end;

procedure TForm1.panggilUlang;
begin
  PlaySound(PChar('D:\Antrian\audioWomanWav\antrian.wav'), 0, SND_FILENAME);
  Terbilang(StrToInt(Label8.Caption));
  PlaySound(nil,0,0);
  Label6.Refresh;
  Image7.Refresh;
end;

procedure TForm1.setAntrianManual;
begin
  Label8.Caption := Edit1.Text;
  Label10.Caption := IntToStr(StrToInt(Edit1.Text) + 1);
  Label8.Refresh;
  Label10.Refresh;
  Edit1.Clear;
  Label3.Refresh;
  Image10.Refresh;
end;

procedure TForm1.panggilSelanjutnya;
begin
  Label8.Caption := IntToStr(StrToInt(Label8.Caption) + 1);
  Label10.Caption := IntToStr(StrToInt(Label10.Caption) + 1);
  Label8.Refresh;
  Label10.Refresh;
  PlaySound(PChar('D:\Antrian\audioWomanWav\antrian.wav'), 0, SND_FILENAME);
  Terbilang(StrToInt(Label8.Caption));
  PlaySound(nil,0,0);
  Label4.Refresh;
  Image9.Refresh;
end;

procedure TForm1.FormActivate(Sender: TObject);
begin
  Label12.Caption:= FormatDateTime('dd-mm-yyyy', Now);
end;

procedure TForm1.Image10Click(Sender: TObject);
begin
  setAntrianManual;
end;

procedure TForm1.Image8Click(Sender: TObject);
begin
  panggilUlang;
end;

procedure TForm1.Image9Click(Sender: TObject);
begin
  panggilSelanjutnya;
end;

procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: char);
begin
  if Key = #13 then
  begin
    Key := #0;
    //Button1;
  end
  else if not (Key in ['0'..'9', #8]) then
  begin
    Key := #0;
    MessageDlg('Nilai yang diinput harus angka !!!', mtError, [mbOK], 0);
  end;
end;

procedure TForm1.Image6Click(Sender: TObject);
begin
  keluar;
end;

procedure TForm1.Image7Click(Sender: TObject);
begin
  keluar;
end;

procedure TForm1.Label6Click(Sender: TObject);
begin
  keluar;
end;

end.

