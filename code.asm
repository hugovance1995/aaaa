BITS 64
section .text
global main



main:
sub rsp ,0x28;
;Stack Alighment (Address bar 16 bakhsh pazir bashe)
and rsp ,FFFFFFFFFFFFFFF0

;Address PEB
;rcx=0
xor rcx,rcx
;gs==>get address teb
;60==>get (process enviroment block) from struct teb
;return addres save on register RAX
mov rax,[gs:0x60]
;+0x18 =>get LDR (loader DATA)
mov rax,[rax+0x18]

;on LDR-->point to first InloaderOrderModuleList =>0x10
mov rsi,[rax+0x10]
; vared InloaderOrderModuleList mishi avalin value flink ast
;read value flink from first list Entry
mov rsi,[rsi]
;first module is ntddll
;Tow module is kernel32 is i need me
;LDR_DATA_TABLE_ENRTY
mov rsi,[rsi]

;Get DLLBase on offset --->+0x30
;usually save base Address on --->RBX --->have base address kernel32.dll
mov rbx,[rsi+0x30]
; save on R8(base address kernel32)
mov r8,rbx
;
mov ebx,[rbx+0x3c]
add rbx ,[r8]

;optional header
mov edx.[bx+0x88] ;x18 for optional header +0x70 DataDirectory --->RVA

;virtual address expert table
add rdx,r8
;image export Directory
;has namedll ,base,number fuction 
;0x14 -->number of function kernel32.dll
mov r10d,[rdx+0x14]
xor r11,r11
;0x20 --->Address of name 
mov r11d,[rdx+0x20]
;base addres kernel32
add r11,r8


mov rcx ,r10
;winexec
mov rax,[0x00686578456E6957]   ;57 69 6E 45 78 65 63

push rax
;point to value winexec
mov rax,rsp
;stack aligment
add rsp,8






jmp kernel_32_find_function







kernel_32_find_function:
;if ecx==0 goto labale
jecxz Function_name_not_found
xor ebx ,ebx
;r11 aval export table ast
;*4--->32bit
mov ebx,[r11+rcx*4]
;name functions
add rbx ,r8
dec rcx
mov r9,qword [rax]
cmp rbx,r9
jz Function_name_found
jnz kernel_32_find_function


jecxz Function_name_not_found:
int 3


Function_name_found:
nop