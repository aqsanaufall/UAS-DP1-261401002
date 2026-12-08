program

const
  MAX = 50;

type
  Mahasiswa = record
    nim        : string[10];
    nama       : string[25];
    tugas      : real;
    uts        : real;
    uas        : real;
    nilaiAkhir : real;
    grade      : char;
  end;

  TDaftar = array[1..MAX] of Mahasiswa;   

function HitungGrade(nilai : real) : char;
begin
  if nilai >= 80 then
    HitungGrade := 'A'
  else if nilai >= 70 then
    HitungGrade := 'B'
  else if nilai >= 60 then
    HitungGrade := 'C'
  else if nilai >= 50 then
    HitungGrade := 'D'
  else
    HitungGrade := 'E';
end;

procedure InputData(var d : TDaftar; var n : integer);
var
  i : integer;
begin
  repeat
    write('Jumlah mahasiswa (1-', MAX, '): ');
    readln(n);
  until (n >= 1) and (n <= MAX);

  for i := 1 to n do
  begin
    writeln('--- Mahasiswa ke-', i, ' ---');
    with d[i] do                        
    begin
      write('NIM   : ');  readln(nim);
      write('Nama  : ');  readln(nama);
      write('Tugas : ');  readln(tugas);
      write('UTS   : ');  readln(uts);
      write('UAS   : ');  readln(uas);
      nilaiAkhir := 0.3 * tugas + 0.3 * uts + 0.4 * uas;
      grade := HitungGrade(nilaiAkhir);
    end;
  end;
end;

procedure TampilData(var d : TDaftar; n : integer);
var
  i : integer;
begin
  writeln;
  writeln('No  NIM         Nama                       Nilai  Grade');
  writeln('---------------------------------------------------------');
  for i := 1 to n do
    writeln(i:2, '  ', d[i].nim:10, '  ', d[i].nama:25, d[i].nilaiAkhir:8:2, d[i].grade:5);
end;

procedure Rekap(var d : TDaftar; n : integer);
var
  i, idxMaks, idxMin, lulus : integer;
  total : real;
  g : char;
  jml : array['A'..'E'] of integer;
begin
  total   := 0;
  lulus   := 0;
  idxMaks := 1;
  idxMin  := 1;
  for g := 'A' to 'E' do
    jml[g] := 0;

  for i := 1 to n do
  begin
    total := total + d[i].nilaiAkhir;
    if d[i].nilaiAkhir > d[idxMaks].nilaiAkhir then
      idxMaks := i;
    if d[i].nilaiAkhir < d[idxMin].nilaiAkhir then
      idxMin := i;
    if d[i].nilaiAkhir >= 60 then
      lulus := lulus + 1;
    jml[d[i].grade] := jml[d[i].grade] + 1;
  end;

  writeln;
  writeln('=========== REKAP ===========');
  writeln('Rata-rata nilai akhir : ', total / n:0:2);
  writeln('Nilai tertinggi       : ', d[idxMaks].nilaiAkhir:0:2, ' (', d[idxMaks].nama, ')');
  writeln('Nilai terendah        : ', d[idxMin].nilaiAkhir:0:2, ' (', d[idxMin].nama, ')');
  writeln('Jumlah lulus (>= 60)  : ', lulus, ' orang');
  writeln('Jumlah tidak lulus    : ', n - lulus, ' orang');
  for g := 'A' to 'E' do
    writeln('Grade ', g, '              : ', jml[g], ' orang');
end;

var
  daftar : TDaftar;
  n : integer;

begin
  InputData(daftar, n);
  TampilData(daftar, n);
  Rekap(daftar, n);
end.
