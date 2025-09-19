.386
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode: DWORD

.data
  ; define your variables here
  numArray DWORD 0,2,5,9,10
  runningTotal DWORD 0

.code 
main PROC 
  ; write your assembly code here
  mov esi, OFFSET numArray
  mov ecx, LENGTHOF numArray

  mov eax, 0				; runningTotal
  mov ebx, 0				; space to do math
Top:
  SUB ebx, [esi]
  ADD esi,TYPE numArray
  ADD ebx, [esi]

  ADD eax, ebx				; add to the running total
  MOV runningTotal, eax
  mov ebx, 0				; reset for a clean loop
  LOOP Top

  INVOKE ExitProcess, 0
main ENDP
END main
