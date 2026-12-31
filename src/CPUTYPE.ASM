; Identify the processor and coprocessor.
.386
code    segment byte public use16
        assume  cs:code,ds:data
        public  CpuProbeClearBuffer2
code    ends
data    segment word public use16
        extrn   Flag33:byte
        extrn   Total:dword
        extrn   Total2:dword
        extrn   Flag34:byte
        extrn   Flag35:byte
        extrn   Flag36:byte
        extrn   Flag37:byte
        extrn   Flag39:byte
        extrn   Total3:dword
        extrn   Flag40:byte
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
        mov byte ptr Flag34,0
        mov eax,ecx
        xor eax,200000h
        push eax
        popfd
        pushfd
        pop eax
        xor eax,ecx
        jne short Branch3
        jmp near ptr Branch4
Branch3:
        mov byte ptr Flag37,1
        xor eax,eax
        db 0Fh,0A2h
        mov dword ptr Flag33,ebx
        mov dword ptr Total,edx
        mov dword ptr Total2,ecx
        mov si,offset Flag33
        mov di,offset Flag40
        mov cx,1
        repe cmpsb
        or cx,cx
        jne short Branch5
        mov byte ptr Flag39,1
        cmp eax,377C0001h
        xor eax,eax
        inc eax
        db 0Fh,0A2h
        mov byte ptr Flag36,al
        and byte ptr Flag36,0Fh
        and al,0F0h
        shr al,1
        shr al,1
        shr al,1
        shr al,1
        mov byte ptr Flag35,al
        and ax,0F00h
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        shr ax,1
        mov byte ptr Flag34,al
        mov dword ptr Total3,edx
Branch5:
        cmp byte ptr Flag34,5
        jne short Branch6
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
        je short Branch7
        mov dl,6
        mov ax,7000h
        push ax
        popf
        pushf
        pop ax
        and ax,7000h
        je short Branch4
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
        jne short Branch8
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
        jne short Branch9
        mov dl,2
        sti
        mov si,0
        mov cx,0FFFFh
        rep lods byte ptr es:[si]
        or cx,cx
        je short Branch9
        mov dl,0
Branch9:
        push cs
        pop es
        std
        mov al,0FBh
        mov cx,3
        call near ptr Branch10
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
