unit uAntrian;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  MMSystem, StrUtils;

const
  MAKS_ANTRIAN = 9999;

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
    Timer1: TTimer;
    procedure Edit1KeyPress(Sender: TObject; var Key: char);
    procedure FormActivate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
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
    procedure PerbaruiTanggal;
    procedure Timer1Timer(Sender: TObject);
private
    FTanggalTerakhir: TDate;
    FSedang: Boolean;
    procedure Panggil(Nomor: Integer);
    procedure SelesaiPanggil(Sender: TObject);
 public

  end;

var
  Form1: TForm1;
  nilai : String;

implementation

{$R *.lfm}

procedure Terbilang(x: Integer; Kata: TStrings);
const
  SATUAN: array[1..11] of string = ('satu','dua','tiga','empat','lima','enam',
    'tujuh','delapan','sembilan','sepuluh','sebelas');

  procedure Gabung(Pembagi: Integer; const Nama: string);
  begin
    Terbilang(x div Pembagi, Kata);
    Kata.Add(Nama);
    Terbilang(x mod Pembagi, Kata);
  end;

begin
  if x <= 0 then Exit;
  if x < 12 then Kata.Add(SATUAN[x])
  else if x < 20 then begin Terbilang(x - 10, Kata); Kata.Add('belas'); end
  else if x < 100 then Gabung(10, 'puluh')
  else if x < 200 then begin Kata.Add('seratus'); Terbilang(x - 100, Kata); end
  else if x < 1000 then Gabung(100, 'ratus')
  else if x < 2000 then begin Kata.Add('seribu'); Terbilang(x - 1000, Kata); end
  else if x < 1000000 then Gabung(1000, 'ribu')
  else if x < 1000000000 then Gabung(1000000, 'juta')
  else Gabung(1000000000, 'milyar');
end;

type
  TPanggilThread = class(TThread)
  public
    Kata: TStringList;
    destructor Destroy; override;
  protected
    procedure Execute; override;
  end;

destructor TPanggilThread.Destroy;
begin
  inherited Destroy;
  Kata.Free;
end;

procedure TPanggilThread.Execute;
var
  i: Integer;
  Folder: string;
begin
  Folder := ExtractFilePath(ParamStr(0)) + 'audioWomanWav\';
  for i := 0 to Kata.Count - 1 do
    if not PlaySound(PChar(Folder + Kata[i] + '.wav'), 0,
      SND_FILENAME or SND_SYNC or SND_NODEFAULT) then
      raise Exception.Create('Gagal memutar: ' + Kata[i] + '.wav');
end;

procedure TForm1.Panggil(Nomor: Integer);
var
  T: TPanggilThread;
begin
  if FSedang then Exit;
  FSedang := True;
  T := nil;
  try
    T := TPanggilThread.Create(True);
    T.Kata := TStringList.Create;
    T.Kata.Add('antrian');
    Terbilang(Nomor, T.Kata);
    T.OnTerminate := @SelesaiPanggil;
    T.FreeOnTerminate := True;   // pasang tepat sebelum Start
    T.Start;
  except
    on E: Exception do
    begin
      FreeAndNil(T);
      FSedang := False;
      MessageDlg('Gagal memulai pemanggilan audio: ' + E.Message,
        mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.SelesaiPanggil(Sender: TObject);
begin
  FSedang := False;
  if TThread(Sender).FatalException <> nil then
    MessageDlg(Exception(TThread(Sender).FatalException).Message,
      mtError, [mbOK], 0);
end;

{ TForm1 }

procedure TForm1.keluar;
begin
   Close;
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
var
  n: Integer;
begin
  n := StrToIntDef(Label8.Caption, 0);
  if n > 0 then Panggil(n);
end;

procedure TForm1.setAntrianManual;
var
  n: Integer;
begin
  if FSedang then Exit;
  if not TryStrToInt(Edit1.Text, n) or (n < 1) or (n > MAKS_ANTRIAN) then
  begin
    MessageDlg(Format('Isi nomor antara 1 sampai %d.', [MAKS_ANTRIAN]),mtError, [mbOK], 0);
    Exit;
  end;
  Label8.Caption := IntToStr(n);
  if n < MAKS_ANTRIAN then
  Label10.Caption := IntToStr(n + 1)
  else
  Label10.Caption := '-';
  Edit1.Clear;
end;

procedure TForm1.panggilSelanjutnya;
var
  n: Integer;
begin
  if FSedang then Exit;

  n := StrToIntDef(Label8.Caption, 0) + 1;

  if n > MAKS_ANTRIAN then
  begin
    MessageDlg('Nomor antrian sudah mencapai batas maksimum.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  Label8.Caption := IntToStr(n);

  if n < MAKS_ANTRIAN then
    Label10.Caption := IntToStr(n + 1)
  else
    Label10.Caption := '-';

  Panggil(n);
end;

procedure TForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := not FSedang;  // tidak bisa ditutup selama memanggil
  if not CanClose then
    MessageDlg('Tunggu hingga pemanggilan audio selesai.',
      mtInformation, [mbOK], 0);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Timer1.Interval := 1000;
  Timer1.Enabled := True;
  PerbaruiTanggal;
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
    setAntrianManual;
  end
  else if not (Key in ['0'..'9', #1, #3, #8, #22, #24]) then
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

procedure TForm1.PerbaruiTanggal;
begin
  // Sesuaikan format tanggal dengan kebutuhan aplikasi Anda
  Label12.Caption := FormatDateTime('dd-mm-yyyy', Date);
  FTanggalTerakhir := Date;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  // Hanya perbarui Label12 jika tanggal sistem sudah berganti (melewati 00:00)
  if Date <> FTanggalTerakhir then
    PerbaruiTanggal;
end;

end.

