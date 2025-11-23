.386
.model flat, stdcall
option casemap:none

; --- Standard Windows Libraries ---
; Visual Studio links these automatically, explicit paths are not needed
includelib kernel32.lib
includelib user32.lib

; --- Function Prototypes ---
; Defining these manually prevents the "cannot open file" error
ExitProcess PROTO :DWORD
MessageBoxA PROTO :DWORD, :DWORD, :DWORD, :DWORD ; 'A' stands for ANSI string version
wsprintfA   PROTO C :VARARG                      ; 'C' calling convention for variable arguments

.data
    ; --- Input Data ---
    numValue    dd 9876543      ; The integer 'n' to be analyzed
    
    ; --- Output Formatting ---
    caption     db "Task 13 Result", 0
    formatStr   db "Number: %d", 13, 10, "Digit count: %d", 0
    buffer      db 128 dup(?)   ; Buffer to store the formatted string

.code
start:
    ; ---------------------------------------------------------
    ; Logic: Count digits in integer 'n'
    ; ---------------------------------------------------------
    
    mov eax, numValue    ; Load the integer 'n' into EAX register
    mov ecx, 10          ; Set divisor to 10
    xor ebx, ebx         ; EBX will act as the digit counter (initialize to 0)

    ; Check for the special case where n = 0 (it has 1 digit)
    cmp eax, 0
    jne CountLoop        ; If not zero, proceed to loop
    inc ebx              ; If zero, set count to 1
    jmp DisplayResult    ; Jump to output

CountLoop:
    ; Repeatedly divide by 10 to strip off digits
    xor edx, edx         ; Clear EDX register (required before DIV instruction)
    div ecx              ; EAX = EAX / 10, EDX = Remainder
    
    inc ebx              ; Increment the digit counter
    
    test eax, eax        ; Check if the quotient (EAX) is zero
    jnz CountLoop        ; If not zero, continue the loop

    ; ---------------------------------------------------------
    ; Output: Format string and show MessageBox
    ; ---------------------------------------------------------
DisplayResult:
    ; Format the result string (similar to C printf)
    ; Params: buffer, format template, original number, digit count
    invoke wsprintfA, addr buffer, addr formatStr, numValue, ebx

    ; Display the MessageBox with the result
    invoke MessageBoxA, 0, addr buffer, addr caption, 0

    ; Terminate the application
    invoke ExitProcess, 0

end start