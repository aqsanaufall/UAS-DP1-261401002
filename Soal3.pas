program nilaiakhir;
var 
tugask,uask,total,nilai,tugas,uas: real;
nama: string;

function hitungnilaiakhir(tugas,uas: real):real;
begin 
write('Masukkan nilai Tugas: '); readln(tugas);
write('Masukkan nilai UAS: '); readln(uas);
tugask:= tugas*0.4;
uask:= uas*0.6;
total:= tugask+uask; 
writeln('Nilai Akhir: ', total:0:2);
end; 

procedure cekkelulusan(nama:string; nilai: real);
begin 
writeln(nama);
nilai:= total;
if nilai >=65 then writeln('Lulus')
else if nilai<65 then writeln('Tidak Lulus');
end;

begin 
write('Masukkan nama anda: '); readln(nama);
hitungnilaiakhir(tugas, uas);
cekkelulusan(nama,nilai);
end.