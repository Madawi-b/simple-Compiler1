main:
push 2
pop y
movx , 14
for:
cmpx 0
be endfor
push y
push y
push 1
pop r1
pop r2
add r2, r1
push r2
pop r1
pop r2
mul r2, r1
push r2
pop y
sub y 1
be for 
 endfor:
