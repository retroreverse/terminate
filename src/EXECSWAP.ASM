; Swap to EMS, XMS or disk while the child runs.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN DosError:BYTE
        EXTRN ExecArea:BYTE
        EXTRN BlockProtocols:BYTE, OtherProtocols:BYTE, VtPageTables:BYTE
; The child saves its swap state in the protocol and character tables.
ExecArea4        equ BlockProtocols+40
ExecArea5        equ BlockProtocols+42
ExecArea6        equ BlockProtocols+50
ExecArea7        equ BlockProtocols+54
ExecArea8        equ BlockProtocols+56
ExecArea9        equ BlockProtocols+58
ExecArea10       equ BlockProtocols+60
ExecArea11       equ BlockProtocols+61
ExecArea12       equ OtherProtocols+3
ExecArea13       equ OtherProtocols+5
ExecArea14       equ OtherProtocols+17
ExecArea15       equ OtherProtocols+19
ExecArea16       equ OtherProtocols+21
ExecArea17       equ OtherProtocols+23
ExecArea18       equ OtherProtocols+25
ExecArea19       equ OtherProtocols+27
ExecArea20       equ VtPageTables+169
        EXTRN SwapBytes:BYTE
        EXTRN SwapSizeHi:BYTE
        EXTRN SwapToEms:BYTE
        EXTRN SwapToDisk:BYTE
        EXTRN ExecArea21:BYTE
        EXTRN ExecArea22:BYTE
        EXTRN ExecArea23:BYTE
        EXTRN ExecArea24:BYTE
        EXTRN ExecArea28:BYTE
        EXTRN ExecArea29:BYTE
        EXTRN PrefixSeg:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        PUBLIC SwapAndExec
        PUBLIC SetSwapMessages
        PUBLIC EmsInstalled
        PUBLIC LinearAddress
        PUBLIC EmsPageFrame
        PUBLIC AllocEmsPages
        PUBLIC ExecSwapUpdateExecSwap10

Branch LABEL BYTE
        DB 0
        DB 0
Branch2 LABEL BYTE
        DB 0
        DB 0
Branch3 LABEL BYTE
        DB 0
        DB 0
Branch4 LABEL BYTE
        DB 0
        DB 0
Branch5 LABEL BYTE
        DB 0
        DB 0
Branch6 LABEL BYTE
        DB 0
        DB 0
Branch7 LABEL BYTE
        DB 0
        DB 0
Branch8 LABEL BYTE
        DB 0
        DB 0
Branch9 LABEL BYTE
        DB 4 DUP (0)
Branch10 LABEL BYTE
        DB 0
Branch11 LABEL BYTE
        DB 0
Branch12 LABEL BYTE
        DB 0
        DB 0
Branch13 LABEL BYTE
        DB 0
        DB 0
Branch14 LABEL BYTE
        DB 0CFh
Branch15 LABEL BYTE
        DB 0
        DB 0
Branch16 LABEL BYTE
        DB 0
        DB 0
Branch17 LABEL BYTE
        DB 0
        DB 0
Branch18 LABEL BYTE
        DB 0
        DB 0
Branch19 LABEL BYTE
        DB 0
        DB 0
Branch20 LABEL BYTE
        DB 0
        DB 0
Branch21 LABEL BYTE
        DB 0
        DB 0
Branch22 LABEL BYTE
        DB 0
        DB 0
Branch23 LABEL BYTE
        DB 0
        DB 0
Branch24 LABEL BYTE
        DB 0
        DB 0
Branch25 LABEL BYTE
        DB 0
        DB 0
Branch26 LABEL BYTE
        DB 0
        DB 0
Branch27 LABEL BYTE
        DB 0
        DB 0
Branch28 LABEL BYTE
        DB 514 DUP (0)
Branch29 LABEL BYTE
        DB 16 DUP (0)
Branch30 LABEL BYTE
        DB 'Swapping out...'
Branch31 LABEL BYTE
        DB 0Dh
        DB 15 DUP (20h)
        DB 0Dh
Branch32 LABEL BYTE
        DB 0Dh
        DB 0Ah
        DB 'Swapping in...'
Branch33 LABEL BYTE
        DB 0Dh
        DB 14 DUP (20h)
        DB 0Dh
Branch34 LABEL BYTE
        DB 1
SwapAndExec LABEL FAR
        push bp
        mov bp,sp
        les di,dword ptr [bp+6]
        mov word ptr cs:[Branch20],di
        mov word ptr cs:[Branch21],es
        les di,dword ptr [bp+0Ah]
        mov word ptr cs:[Branch18],di
        mov word ptr cs:[Branch19],es
        mov word ptr cs:[Branch16],sp
        mov word ptr cs:[Branch17],ss
        mov word ptr cs:[Branch15],ds
        mov ax,word ptr SwapBytes
        mov word ptr cs:[Branch],ax
        mov ax,word ptr SwapSizeHi
        mov word ptr cs:[Branch2],ax
        mov ax,word ptr ExecArea22
        mov word ptr cs:[Branch3],ax
        mov ax,word ptr ExecArea23
        mov word ptr cs:[Branch4],ax
        mov ax,word ptr ExecArea24
        mov word ptr cs:[Branch5],ax
        mov ax,word ptr PrefixSeg
        mov word ptr cs:[Branch6],ax
        mov word ptr cs:[Branch7],1
        push ds
        push cs
        pop ds
        mov ax,351Bh
        int 21h                         ; DOS services
        mov word ptr ExecArea14,bx
        mov word ptr ExecArea15,es
        mov ax,3523h
        int 21h                         ; DOS services
        mov word ptr ExecArea16,bx
        mov word ptr ExecArea17,es
        mov ax,251Bh
        mov dx,OFFSET Branch14
        int 21h                         ; DOS services
        mov al,23h
        int 21h                         ; DOS services
        cmp byte ptr ExecArea20,1
        jne Branch35
        mov ah,40h
        mov bx,2
        mov cx,0Fh
        mov dx,OFFSET Branch30
        int 21h                         ; DOS services
Branch35:
        pop ds
        mov ax,word ptr SwapBytes
        mov word ptr cs:[Branch8],ax
        mov ax,word ptr SwapSizeHi
        mov word ptr cs:[Branch9],ax
        mov byte ptr cs:[Branch10],0
        mov byte ptr cs:[Branch11],0
        cmp byte ptr SwapToEms,0
        je Branch36
        jmp short Branch37
Branch36:
        cmp byte ptr ExecArea21,0
        je Branch38
        jmp near ptr Branch39
Branch38:
        cmp byte ptr SwapToDisk,0
        jne Branch40
        jmp near ptr Branch41
Branch40:
        push cs
        pop ds
        mov bx,word ptr cs:[Branch5]
        mov ax,4200h
        xor cx,cx
        xor dx,dx
        int 21h                         ; DOS services
        jae Branch42
        jmp near ptr Branch41
Branch42:
        mov cx,8000h
        cmp word ptr cs:[Branch9],0
        jne Branch43
        cmp word ptr cs:[Branch8],8000h
        jae Branch43
        mov cx,word ptr cs:[Branch8]
Branch43:
        sub word ptr cs:[Branch8],cx
        sbb word ptr cs:[Branch9],0
        mov dx,12BAh
        mov ah,40h
        int 21h                         ; DOS services
        jb Branch44
        cmp ax,cx
        je Branch45
Branch44:
        jmp near ptr Branch41
Branch45:
        mov ax,ds
        add ax,800h
        mov ds,ax
        mov ax,word ptr cs:[Branch8]
        or ax,word ptr cs:[Branch9]
        jne Branch42
        mov ah,45h
        int 21h                         ; DOS services
        jb Branch46
        mov bx,ax
        mov ah,3Eh
        int 21h                         ; DOS services
Branch46:
        jmp near ptr Branch47
Branch37:
        mov es,word ptr ExecArea23
        mov dx,word ptr ExecArea22
        mov ah,47h
        int 67h                         ; Expanded memory manager
        xor bx,bx
        mov ax,cs
        mov ds,ax
Branch48:
        mov ax,4400h
        int 67h                         ; Expanded memory manager
        or ah,ah
        je Branch49
        jmp near ptr Branch41
Branch49:
        mov cx,4000h
        cmp word ptr cs:[Branch9],0
        jne Branch50
        cmp word ptr cs:[Branch8],4000h
        jae Branch50
        mov cx,word ptr cs:[Branch8]
Branch50:
        sub word ptr cs:[Branch8],cx
        sbb word ptr cs:[Branch9],0
        xor di,di
        mov si,12BAh
        cld
        shr cx,1
        jae Branch51
        movsb
Branch51:
        rep movsw
        inc bx
        mov ax,ds
        add ax,400h
        mov ds,ax
        mov ax,word ptr cs:[Branch8]
        or ax,word ptr cs:[Branch9]
        jne Branch48
        mov byte ptr cs:[Branch10],1
        jmp short Branch47
Branch39:
        mov ax,word ptr ExecArea28
        mov word ptr cs:[Branch12],ax
        mov ax,word ptr ExecArea29
        mov word ptr cs:[Branch13],ax
        mov ax,cs
        mov es,ax
        mov bx,12BAh
        mov di,OFFSET Branch29
        mov si,di
        cld
        mov ax,word ptr cs:[Branch8]
        mov dx,word ptr cs:[Branch9]
        test ax,1
        je Branch52
        add ax,1
        adc dx,0
Branch52:
        stosw
        mov ax,dx
        stosw
        xor ax,ax
        stosw
        mov ax,bx
        stosw
        mov ax,cs
        stosw
        mov ax,word ptr cs:[Branch3]
        stosw
        xor ax,ax
        stosw
        stosw
        mov ah,0Bh
        push ds
        push cs
        pop ds
        call dword ptr cs:[Branch12]
        pop ds
        mov byte ptr cs:[Branch11],1
Branch47:
        push cs
        pop ds
        cmp byte ptr ExecArea20,1
        jne Branch53
        mov ah,40h
        mov bx,2
        mov cx,11h
        mov dx,OFFSET Branch31
        int 21h                         ; DOS services
Branch53:
        mov ah,2Fh
        int 21h                         ; DOS services
        mov word ptr ExecArea18,bx
        mov word ptr ExecArea19,es
        mov ax,word ptr ExecArea6
        mov es,ax
        dec ax
        mov ds,ax
        mov cx,word ptr ExecArea
        mov word ptr cs:[Branch22],cx
        mov ax,OFFSET Branch29
        mov bx,cs
        cli
        mov ss,bx
        mov sp,ax
        sti
        mov bp,sp
        sub sp,0EEh
        mov ax,12C9h
        mov cl,4
        shr ax,cl
        add bx,ax
        sub bx,word ptr cs:[Branch6]
        mov ah,4Ah
        int 21h                         ; DOS services
        jae Branch54
        jmp near ptr Branch55
Branch54:
        mov ax,word ptr es:[2Ch]
        mov word ptr [bp-0Eh],ax
        push ss
        pop es
        cld
        lds si,dword ptr cs:[Branch18]
        lea di,[bp-6Eh]
        lodsb
        cmp al,3Fh
        jb Branch56
        mov al,3Fh
Branch56:
        mov cl,al
        xor ch,ch
        rep movsb
        xor al,al
        stosb
        lds si,dword ptr cs:[Branch20]
        lea di,[bp-0EEh]
        lodsb
        cmp al,7Eh
        jb Branch57
        mov al,7Eh
Branch57:
        stosb
        mov cl,al
        xor ch,ch
        rep movsb
        mov al,0Dh
        stosb
        push ss
        pop ds
        lea si,[bp-0EEh]
        mov word ptr [bp-0Ch],si
        mov word ptr [bp-0Ah],ds
        inc si
        lea di,[bp-1Eh]
        mov word ptr [bp-8],di
        mov word ptr [bp-6],es
        mov ax,2901h
        int 21h                         ; DOS services
        lea di,[bp-2Eh]
        mov word ptr [bp-4],di
        mov word ptr [bp-2],es
        mov ax,2901h
        int 21h                         ; DOS services
        lea dx,[bp-6Eh]
        lea bx,[bp-0Eh]
        mov ax,4B00h
        int 21h                         ; DOS services
        jb Branch58
        xor ax,ax
Branch58:
        mov word ptr cs:[Branch7],ax
        mov ax,OFFSET Branch29
        mov bx,cs
        cli
        mov ss,bx
        mov sp,ax
        sti
        mov es,word ptr cs:[Branch6]
        mov bx,word ptr cs:[Branch22]
        mov ah,4Ah
        int 21h                         ; DOS services
        jae Branch55
        mov ax,4C01h
        int 21h                         ; DOS services
Branch55:
        mov dx,word ptr cs:[Branch27]
        mov ds,word ptr cs:[Branch28]
        mov ah,1Ah
        int 21h                         ; DOS services
        push cs
        pop ds
        mov ax,251Bh
        mov dx,OFFSET Branch14
        int 21h                         ; DOS services
        mov al,23h
        int 21h                         ; DOS services
        cmp byte ptr ExecArea20,1
        jne Branch59
        xor bh,bh
        mov ah,3
        int 10h                         ; Video BIOS
        mov word ptr ExecArea9,dx
        mov ah,40h
        mov bx,2
        mov cx,10h
        mov dx,OFFSET Branch32
        int 21h                         ; DOS services
Branch59:
        mov ax,word ptr ExecArea4
        mov word ptr ExecArea7,ax
        mov ax,word ptr ExecArea5
        mov word ptr ExecArea8,ax
        cmp byte ptr ExecArea10,0
        je Branch60
        jmp short Branch61
Branch60:
        cmp byte ptr ExecArea11,0
        je Branch62
        jmp near ptr Branch63
Branch62:
        push cs
        pop ds
        mov bx,word ptr cs:[Branch5]
        mov ax,4200h
        xor cx,cx
        xor dx,dx
        int 21h                         ; DOS services
        jae Branch64
        mov ax,4C01h
        int 21h                         ; DOS services
Branch64:
        mov cx,8000h
        cmp word ptr cs:[Branch9],0
        jne Branch65
        cmp word ptr cs:[Branch8],8000h
        jae Branch65
        mov cx,word ptr cs:[Branch8]
Branch65:
        sub word ptr cs:[Branch8],cx
        sbb word ptr cs:[Branch9],0
        mov dx,12BAh
        mov ah,3Fh
        int 21h                         ; DOS services
        jae Branch66
        mov ax,4C01h
        int 21h                         ; DOS services
Branch66:
        cmp ax,cx
        je Branch67
        mov ax,4C01h
        int 21h                         ; DOS services
Branch67:
        mov ax,ds
        add ax,800h
        mov ds,ax
        mov ax,word ptr cs:[Branch8]
        or ax,word ptr cs:[Branch9]
        jne Branch64
        jmp near ptr Branch41
Branch61:
        mov ds,word ptr cs:[Branch4]
        mov dx,word ptr cs:[Branch3]
        mov ax,cs
        mov es,ax
        xor bx,bx
Branch68:
        mov ax,4400h
        int 67h                         ; Expanded memory manager
        or ah,ah
        je Branch69
        mov ax,4C01h
        int 21h                         ; DOS services
Branch69:
        mov cx,4000h
        cmp word ptr cs:[Branch9],0
        jne Branch70
        cmp word ptr cs:[Branch8],4000h
        jae Branch70
        mov cx,word ptr cs:[Branch8]
Branch70:
        sub word ptr cs:[Branch8],cx
        sbb word ptr cs:[Branch9],0
        xor si,si
        mov di,12BAh
        cld
        shr cx,1
        jae Branch71
        movsb
Branch71:
        rep movsw
        inc bx
        mov ax,es
        add ax,400h
        mov es,ax
        mov ax,word ptr cs:[Branch8]
        or ax,word ptr cs:[Branch9]
        jne Branch68
        mov ah,48h
        int 67h                         ; Expanded memory manager
        jmp short Branch41
Branch63:
        mov ax,cs
        mov es,ax
        mov bx,12BAh
        mov di,OFFSET Branch29
        mov si,di
        cld
        mov ax,word ptr cs:[Branch8]
        mov dx,word ptr cs:[Branch9]
        test ax,1
        je Branch72
        add ax,1
        adc dx,0
Branch72:
        stosw
        mov ax,dx
        stosw
        mov ax,word ptr cs:[Branch3]
        stosw
        xor ax,ax
        stosw
        stosw
        xor ax,ax
        stosw
        mov ax,bx
        stosw
        mov ax,cs
        stosw
        mov ah,0Bh
        push ds
        push cs
        pop ds
        call dword ptr cs:[Branch12]
        pop ds
Branch41:
        push cs
        pop ds
        cmp byte ptr ExecArea20,1
        jne Branch73
        mov ah,40h
        mov bx,2
        mov cx,10h
        mov dx,OFFSET Branch33
        int 21h                         ; DOS services
        xor bh,bh
        mov ah,2
        mov dx,word ptr ExecArea9
        int 10h                         ; Video BIOS
Branch73:
        cli
        mov ss,word ptr ExecArea13
        mov sp,word ptr ExecArea12
        sti
        mov ax,251Bh
        mov dx,word ptr cs:[Branch23]
        mov ds,word ptr cs:[Branch24]
        int 21h                         ; DOS services
        mov ax,2523h
        mov dx,word ptr cs:[Branch25]
        mov ds,word ptr cs:[Branch26]
        int 21h                         ; DOS services
        mov ds,word ptr cs:[Branch15]
        mov ax,word ptr cs:[Branch7]
        mov word ptr DosError,ax
        pop bp
        retf 8
        nop
SetSwapMessages LABEL FAR
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        mov byte ptr cs:[Branch34],al
        retf 2
        inc bp
        dec bp
        dec bp
        pop ax
        pop ax
        pop ax
        pop ax
        xor byte ptr [bx+si],al
EmsInstalled LABEL FAR
        mov ax,3567h
        int 21h                         ; DOS services
        mov ax,es
        or ax,bx
        jne Branch74
        cmp byte ptr es:[bx],0CFh
        jne Branch74
        xor al,al
        retf
Branch74:
        push ds
        push cs
        pop ds
        mov dx,12C7h
        mov ax,3D02h
        int 21h                         ; DOS services
        pop ds
        mov bx,ax
        mov al,0
        jb Branch75
        mov ax,4400h
        int 21h                         ; DOS services
        jb Branch76
        and dx,80h
        je Branch76
        mov ax,4407h
        int 21h                         ; DOS services
        jb Branch76
        or al,al
        je Branch76
        push bx
        mov ah,30h
        int 21h                         ; DOS services
        pop bx
        xchg ah,al
        cmp ax,30Ah
        jb Branch77
        mov ax,440Ah
        int 21h                         ; DOS services
        jb Branch77
        and dx,8000h
        jne Branch76
Branch77:
        mov al,1
        jmp short Branch78
Branch76:
        xor al,al
Branch78:
        push ax
        mov ah,3Eh
        int 21h                         ; DOS services
        pop ax
Branch75:
        retf
LinearAddress LABEL NEAR
        mov bx,sp
        mov ax,word ptr ss:[bx+4]
        xor dx,dx
        mov cx,4
Branch79:
        shl ax,1
        rcl dx,1
        loop Branch79
        add ax,word ptr ss:[bx+2]
        adc dx,0
        push dx
        push ax
        mov ax,word ptr ss:[bx+8]
        xor dx,dx
        mov cx,4
Branch80:
        shl ax,1
        rcl dx,1
        loop Branch80
        add ax,word ptr ss:[bx+6]
        adc dx,0
        pop bx
        pop cx
        sub ax,bx
        sbb dx,cx
        retn 8
EmsPageFrame LABEL FAR
        mov ah,41h
        int 67h                         ; Expanded memory manager
        or ah,ah
        mov ax,bx
        je Branch81
        xor ax,ax
Branch81:
        retf
AllocEmsPages LABEL FAR
        mov bx,sp
        mov bx,word ptr ss:[bx+4]
        mov ah,43h
        int 67h                         ; Expanded memory manager
        or ah,ah
        mov ax,dx
        je Branch82
        mov ax,0FFFFh
Branch82:
        retf 2
ExecSwapUpdateExecSwap10 LABEL FAR
        mov bx,sp
        mov dx,word ptr ss:[bx+4]
        mov ah,45h
        int 67h                         ; Expanded memory manager
        retf 2


        DB 0
        DB 0
CODE    ENDS
        END
