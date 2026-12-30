; CPU detection.
.386
DATA    SEGMENT WORD PUBLIC USE16
        EXTRN CpuPArea19:BYTE
        EXTRN CpuPArea20:BYTE
        EXTRN CpuPArea21:BYTE
        EXTRN CpuPArea22:BYTE
        EXTRN CpuPArea23:BYTE
        EXTRN CpuPArea24:BYTE
        EXTRN CpuPArea25:BYTE
        EXTRN CpuPArea26:BYTE
        EXTRN CpuPArea27:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC USE16
        ASSUME CS:CODE,DS:DATA
        PUBLIC CpuProbeClearBuffer2
        PUBLIC CpuProbeUpdateCpuProbe17

CpuProbeClearBuffer2 LABEL FAR
        pushf
        push cx
        push dx
        push di
        push si
        push es
        push bp
        jmp near ptr Branch
Branch2:
        mov byte ptr CpuPArea22,0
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
        mov byte ptr CpuPArea25,1
        xor eax,eax
        db 0Fh,0A2h
        mov dword ptr CpuPArea19,ebx
        mov dword ptr CpuPArea20,edx
        mov dword ptr CpuPArea21,ecx
        mov si,2DCAh
        mov di,2DE0h
        mov cx,1
        repe cmpsb
        or cx,cx
        jne Branch5
        mov byte ptr CpuPArea26,1
        cmp eax,377C0001h
        xor eax,eax
        inc eax
        db 0Fh,0A2h
        mov byte ptr CpuPArea24,al
        and byte ptr CpuPArea24,0Fh
        and al,0F0h
        shr al,1
        shr al,1
        shr al,1
        shr al,1
        mov byte ptr CpuPArea23,al
        and ax,0F00h
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        mov byte ptr CpuPArea22,al
        mov dword ptr CpuPArea27,edx
Branch5:
        cmp byte ptr CpuPArea22,5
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
        and esp,0FFFFFFFCh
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
        call near ptr CpuProbeUpdateCpuProbe17
Branch10:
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
CpuProbeUpdateCpuProbe17 LABEL FAR
        pop di
        add di,9
        jmp short Branch10

CODE    ENDS
        END
