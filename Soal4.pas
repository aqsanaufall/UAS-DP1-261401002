program rekaplulus;

var 
i: integer;

const
  MAX = 30;

type
  TMahasiswa = record
    nim        : string[10];
    nama       : string[25];
    tugas      : real;
    uts        : real;
    uas        : real;
    nilaiAkhir : real;
  end;

  TDaftar = array[1..MAX] of Mahasiswa;  

  begin
  repeat
    write('Jumlah mahasiswa (1-', MAX, '): ');
    readln(n);
  until (n >= 1) and (n <= MAX);

  for i := 1 to n do
  begin
    writeln('--- Mahasiswa ke-', i, ' ---');
    with TDaftar[i] do                         
    begin
      write('NIM   : ');  readln(nim);
      write('Nama  : ');  readln(nama);
      write('Tugas : ');  readln(tugas);
      write('UAS   : ');  readln(uas);
      nilaiAkhir := 0.4 * tugas + 0.6 * uas;
      end;
    end;

    
end.

