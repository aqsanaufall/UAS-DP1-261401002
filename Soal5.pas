program interaktif;
uses crt;
var 
fak,pil,n: integer;

begin 
clrscr;
writeln('Pilih Salah Satu: ');
writeln('1. Hitung faktorial N');
writeln('2. Cek bilangan ganjil genap');
writeln('3. Hitung rata-rata nilai');
writeln('4. Keluar');
writeln('Pilihan anda: ');readln(pil);

case pil of
1 : writeln('Masukkan N: '); readln(n);
 fak := n;
  for i := 2 to n do
    fak := n * i;
  writeln;
  writeln(n, '! = ', fak);
end;
2: