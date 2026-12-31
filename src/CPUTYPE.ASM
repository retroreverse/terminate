; Low-level services for CpuProbe.
.386
code    segment byte public use16
        assume  cs:code,ds:data
        public  CpuProbeClearBuffer2
code    ends
data    segment word public use16
        extrn   CpuPArea20:dword
        extrn   CpuPArea21:dword
        extrn   CpuPArea22:dword
        extrn   CpuPArea23:byte
        extrn   CpuPArea24:byte
        extrn   CpuPArea25:byte
        extrn   CpuPArea26:byte
        extrn   CpuPArea27:byte
        extrn   CpuPArea28:dword
        extrn   CpuPArea29:byte
data    ends
code    segment byte public use16
; Cpu Probe Clear Buffer.
CpuProbeClearBuffer2:
        pushf
        push cx
        push dx
        push di
        push si
        push es
        push bp
        jmp near ptr Branch
Branch2:
        mov byte ptr CpuPArea23,0
        mov eax,ecx
        xor eax,200000h
        push eax
        popfd
        pushfd
        pop eax
        xor eax,ecx
        jne Branch3
        jmp near ptr Branch4
Branch3:
        mov byte ptr CpuPArea26,1
        xor eax,eax
        db 0Fh,0A2h
        mov dword ptr CpuPArea20,ebx
        mov dword ptr CpuPArea21,edx
        mov dword ptr CpuPArea22,ecx
        mov si,offset CpuPArea20
        mov di,offset CpuPArea29
        mov cx,1
        repe cmpsb
        or cx,cx
        jne Branch5
        mov byte ptr CpuPArea27,1
        db 66h
        cmp ax,1
        jl short Branch5
        xor eax,eax
        inc eax
        db 0Fh,0A2h
        mov byte ptr CpuPArea25,al
        and byte ptr CpuPArea25,0Fh
        and al,0F0h
        shr al,1
        shr al,1
        shr al,1
        shr al,1
        mov byte ptr CpuPArea24,al
        and ax,0F00h
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        mov byte ptr CpuPArea23,al
        mov dword ptr CpuPArea28,edx
Branch5:
        cmp byte ptr CpuPArea23,5
        jne Branch6
        mov dl,0Ah
        jmp near ptr Branch4
Branch6:
        mov dl,9
        jmp near ptr Branch4
Branch:
        xor ax,ax
        push ax
        popf
        pushf
        pop ax
        and ax,0F000h
        cmp ax,0F000h
        je Branch7
        mov dl,6
        mov ax,7000h
        push ax
        popf
        pushf
        pop ax
        and ax,7000h
        je Branch4
        inc dl
        mov edx,esp
        and esp,-4
        pushfd
        pop eax
        mov ecx,eax
        xor eax,40000h
        push eax
        popfd
        pushfd
        pop eax
        xor eax,ecx
        shr eax,12h
        push ecx
        popfd
        mov esp,edx
        and eax,1
        mov dl,9
        cmp eax,1
        jne Branch8
        nop
        nop
        jmp near ptr Branch2
Branch8:
        mov dl,7
        jmp short Branch4
        nop
Branch7:
        mov dl,4
        mov al,0FFh
        mov cl,21h
        shr al,cl
        jne Branch9
        mov dl,2
        sti
        mov si,0
        mov cx,0FFFFh
        rep lods byte ptr es:[si]
        or cx,cx
        je Branch9
        mov dl,0
Branch9:
        push cs
        pop es
        std
        mov al,0FBh
        mov cx,3
        call Branch10
Branch11:
        cli
        rep stosb
        cld
        nop
        nop
        nop
        inc dx
        nop
        sti
Branch4:
        pop bp
        mov al,dl
        pop es
        pop si
        pop di
        pop dx
        pop cx
        popf
        retf
Branch10:
        pop di
        add di,9
        jmp short Branch11
code    ends
        end
