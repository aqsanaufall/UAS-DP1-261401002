program segitigasiku2; 
uses crt; 
var 
n,i,j: integer;

begin 
write('Masukkan N: ');readln(n);

for i := 1 to n do
  begin
    for j := 1 to i do
      write('1 ', '0 ');
    writeln;
    end;
end.