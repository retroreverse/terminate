; Text display, keyboard and screen windows.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN OpCrArea:BYTE
        EXTRN OpCrArea2:BYTE
        EXTRN OpCrArea3:BYTE
        EXTRN OpCrArea5:BYTE
        EXTRN OpCrArea6:BYTE
        EXTRN OpCrArea7:BYTE
        EXTRN OpCrArea9:BYTE
        EXTRN OpCrArea10:BYTE
        EXTRN PartArea:BYTE
        EXTRN BiosSeg:BYTE
        EXTRN DirectVideo:BYTE
        EXTRN CheckSnow:BYTE
        EXTRN ColoArea36:BYTE
        EXTRN OpCrArea13:BYTE
        EXTRN CostArea99:BYTE
        EXTRN OpCrArea14:BYTE
        EXTRN OpCrArea15:BYTE
        EXTRN OpCrArea16:BYTE
        EXTRN OpCrArea17:BYTE
        EXTRN OpCrArea18:BYTE
        EXTRN OpCrArea19:BYTE
        EXTRN OpCrArea20:BYTE
        EXTRN OpCrArea21:BYTE
        EXTRN OpCrArea22:BYTE
        EXTRN OpCrArea23:BYTE
        EXTRN OpCrArea24:BYTE
        EXTRN OpCrArea25:BYTE
        EXTRN OpCrArea26:BYTE
        EXTRN OpCrArea27:BYTE
        EXTRN OpCrArea28:BYTE
        EXTRN OpCrArea29:BYTE
        EXTRN OpCrArea30:BYTE
        EXTRN OpCrArea31:BYTE
        EXTRN OpCrArea33:BYTE
        EXTRN OpCrArea34:BYTE
        EXTRN OpCrArea35:BYTE
        EXTRN OpCrArea36:BYTE
        EXTRN OpCrArea40:BYTE
        EXTRN OpCrArea43:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        EXTRN GetAdapterType:NEAR
        EXTRN FlushScreen:NEAR
        EXTRN ExitOpCrt:FAR
        PUBLIC OpCrtUpdateOpCrt14
        PUBLIC KeyReady
        PUBLIC OpCrtGetOpCrt8
        PUBLIC OpCrtUpdateOpCrt15
        PUBLIC OpCrtGetOpCrt9
        PUBLIC OpCrtUpdateOpCrt16
        PUBLIC OpCrtUpdateOpCrt17
        PUBLIC OpCrtUpdateOpCrt18
        PUBLIC OpCrtUpdateOpCrt19
        PUBLIC OpCrtUpdateOpCrt20
        PUBLIC OpCrtUpdateOpCrt21
        PUBLIC OpCrtUpdateOpCrt22
        PUBLIC OpCrtUpdateOpCrt23
        PUBLIC OpCrtUpdateOpCrt24
        PUBLIC OpCrtUpdateOpCrt25
        PUBLIC OpCrtUpdateOpCrt26
        PUBLIC OpCrtUpdateOpCrt27
        PUBLIC AssignConsole
        PUBLIC OpCrtUpdateOpCrt28
        PUBLIC OpCrtUpdateOpCrt29
        PUBLIC OpCrtUpdateOpCrt30
        PUBLIC MoveCursor
        PUBLIC CursorCol
        PUBLIC OpCrtGetOpCrt10
        PUBLIC OpCrtUpdateOpCrt31
        PUBLIC SetTextMode
        PUBLIC SetWindow
        PUBLIC ClearWindow
        PUBLIC WaitMillis
        PUBLIC StartTone
        PUBLIC StopTone

Branch LABEL BYTE
        DW DATA
Branch2 LABEL BYTE
        DB 0FFh
        DB 0
        DB 1
        DB 0FFh
        DB 3
        DB 3
        DB 5
        DB 4
        DB 4
        DB 0FFh
        DB 2
        DB 2
        DB 2
Branch3 LABEL BYTE
        DB 4 DUP (0)
        DB 3
        DB 3
        DB 5
        DB 4
        DB 4
        DB 0
        DB 2
        DB 2
        DB 2
OpCrtUpdateOpCrt14 LABEL NEAR
        mov word ptr OpCrArea22,19h
        mov word ptr OpCrArea36,19h
        mov word ptr OpCrArea33,18h
        and word ptr OpCrArea18,0FFh
        mov al,byte ptr OpCrArea5
        cmp al,0FFh
        je Branch4
        cmp al,4
        ja Branch4
        mov byte ptr OpCrArea23,al
        mov byte ptr OpCrArea24,al
        cmp al,2
        jae Branch5
        mov byte ptr OpCrArea24,0
        mov byte ptr OpCrArea23,1
        cmp byte ptr OpCrArea18,7
        jne Branch6
        mov byte ptr OpCrArea23,0
Branch6:
        retn
Branch5:
        jmp short Branch7
Branch4:
        mov ax,1A00h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        cmp al,1Ah
        jne Branch8
        mov dx,bx
        cmp dl,0Ch
        ja Branch8
        mov al,dl
        mov bx,OFFSET Branch2
        xlat byte ptr cs:[bx]
        cmp al,0FFh
        je Branch8
        mov byte ptr OpCrArea23,al
        mov al,dl
        or dh,dh
        je Branch9
        cmp dh,0Ch
        ja Branch9
        cmp dh,dl
        jb Branch9
        mov al,dh
Branch9:
        mov bx,OFFSET Branch3
        xlat byte ptr cs:[bx]
        mov byte ptr OpCrArea24,al
        jmp short Branch7
Branch8:
        mov byte ptr OpCrArea23,3
        mov byte ptr OpCrArea24,3
        mov bx,0FF10h
        mov cx,0FFFFh
        mov ax,1200h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        xor al,al
        cmp cx,0FFFFh
        je Branch10
        cmp bh,1
        ja Branch10
        cmp bh,1
        je Branch11
        cmp byte ptr OpCrArea18,7
        je Branch12
        jmp short Branch7
Branch11:
        cmp byte ptr OpCrArea18,7
        jne Branch12
Branch7:
        mov cx,word ptr BiosSeg
        mov es,cx
        mov cl,byte ptr es:[84h]
        mov byte ptr OpCrArea33,cl
        inc cl
        mov byte ptr OpCrArea22,cl
        mov byte ptr OpCrArea36,cl
        cmp byte ptr OpCrArea21,50h
        ja Branch13
        cmp cl,19h
        je Branch13
        cmp cl,2Bh
        jne Branch14
        cmp byte ptr OpCrArea23,3
        je Branch15
Branch14:
        cmp cl,32h
        jne Branch13
        cmp byte ptr OpCrArea23,4
        jne Branch13
Branch15:
        or word ptr OpCrArea18,100h
Branch13:
        retn
Branch10:
        mov byte ptr OpCrArea24,0
Branch12:
        cmp byte ptr OpCrArea23,3
        jne Branch13
        mov byte ptr OpCrArea23,1
        cmp byte ptr OpCrArea18,7
        jne Branch13
        mov byte ptr OpCrArea23,0
        retn
KeyReady LABEL FAR
        cmp byte ptr OpCrArea43,0
        ja Branch16
        cmp byte ptr OpCrArea6,1
        jne Branch17
        mov ah,11h
        int 16h                         ; Keyboard BIOS
        jmp short Branch18
Branch17:
        mov ah,1
        int 16h                         ; Keyboard BIOS
Branch18:
        mov al,0
        je Branch19
Branch16:
        mov al,1
Branch19:
        retf
OpCrtGetOpCrt8 LABEL FAR
        int 28h                         ; DOS idle
        push cs
        call near ptr KeyReady
        or al,al
        je OpCrtGetOpCrt8
        cmp byte ptr OpCrArea6,1
        jne Branch20
        mov ah,10h
        int 16h                         ; Keyboard BIOS
        cmp al,0E0h
        jne Branch21
        cmp ah,0
        je Branch21
        xor al,al
Branch21:
        retf
Branch20:
        mov ah,0
        int 16h                         ; Keyboard BIOS
        retf
OpCrtUpdateOpCrt15 LABEL NEAR
        cmp byte ptr OpCrArea19,0
        je Branch22
        mov byte ptr OpCrArea19,0
Branch23:
        push cs
        call near ptr KeyReady
        or al,al
        je Branch24
        push cs
        call near ptr OpCrtGetOpCrt8
        jmp short Branch23
Branch24:
        mov al,5Eh
        call near ptr OpCrtUpdateOpCrt27
        mov al,43h
        call near ptr OpCrtUpdateOpCrt27
        mov al,0Dh
        call near ptr OpCrtUpdateOpCrt27
        mov al,0Ah
        call near ptr OpCrtUpdateOpCrt27
        call near ptr ExitOpCrt
Branch22:
        retn
OpCrtGetOpCrt9 LABEL FAR
        mov al,byte ptr OpCrArea43
        mov byte ptr OpCrArea43,0
        or al,al
        jne Branch25
        push cs
        call near ptr OpCrtGetOpCrt8
        or al,al
        jne Branch25
        mov byte ptr OpCrArea43,ah
        or ah,ah
        jne Branch25
        mov al,3
Branch25:
        call near ptr OpCrtUpdateOpCrt15
        retf
OpCrtUpdateOpCrt16 LABEL NEAR
        cmp byte ptr ColoArea36,0
        je Branch26
        cmp byte ptr OpCrArea30,1
        je Branch26
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea20
        shl bx,1
        mov word ptr es:[bx+50h],dx
        xor ah,ah
        mov al,dh
        mul byte ptr OpCrArea21
        xor dh,dh
        add ax,dx
        shl ax,1
        add ax,word ptr es:[4Eh]
        shr ax,1
        mov bx,ax
        mov dx,word ptr es:[63h]
        mov al,0Eh
        out dx,al
        jmp short Branch27
Branch27:
        mov al,bh
        inc dx
        out dx,al
        jmp short Branch28
Branch28:
        dec dx
        mov al,0Fh
        out dx,al
        jmp short Branch29
Branch29:
        mov al,bl
        inc dx
        out dx,al
        jmp short Branch30
Branch30:
        retn
Branch26:
        mov bh,byte ptr OpCrArea20
        mov ah,2
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
OpCrtUpdateOpCrt17 LABEL NEAR
        cmp byte ptr ColoArea36,0
        je Branch31
        cmp byte ptr OpCrArea30,1
        je Branch31
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea20
        shl bx,1
        mov dx,word ptr es:[bx+50h]
        mov cx,word ptr es:[60h]
        retn
Branch31:
        mov bh,byte ptr OpCrArea20
        mov ah,3
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch32:
        call near ptr OpCrtUpdateOpCrt17
        mov ax,cx
        retn
OpCrtUpdateOpCrt18 LABEL NEAR
        mov bx,4
Branch33:
        dec bx
        jne Branch33
        cmp al,byte ptr es:[di]
        loope OpCrtUpdateOpCrt18
        retn
        push ds
        push ax
        mov ds,word ptr cs:[Branch]
        mov al,byte ptr DirectVideo
        mov byte ptr OpCrArea19,al
        pop ax
        pop ds
        iret
        mov al,byte ptr es:[0DC14h]
        mov byte ptr es:[0DC20h],al
        cld
        lodsw
        mov word ptr es:[di+2Ah],ax
        lodsw
        mov word ptr es:[di+2Ch],ax
        lodsw
        mov word ptr es:[di+20h],ax
        add word ptr es:[di+2Eh],6
        iret
OpCrtUpdateOpCrt19 LABEL NEAR
        mov bh,byte ptr OpCrArea20
        mov ah,8
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
OpCrtUpdateOpCrt20 LABEL NEAR
        call near ptr OpCrtUpdateOpCrt19
        and ah,7Fh
        mov byte ptr CostArea99,ah
        mov byte ptr OpCrArea27,ah
        retn
OpCrtUpdateOpCrt21 LABEL NEAR
        mov ah,0Fh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        and al,7Fh
        mov byte ptr OpCrArea18,al
        mov byte ptr OpCrArea21,ah
        mov byte ptr OpCrArea35,ah
        mov byte ptr OpCrArea20,bh
        mov byte ptr OpCrArea26,1
        cmp byte ptr OpCrArea9,0
        je Branch34
        mov byte ptr OpCrArea2,0
Branch34:
        xor dx,dx
        mov cx,word ptr PartArea
        cmp al,7
        je Branch35
        mov cx,word ptr BiosSeg
        mov es,cx
        mov cx,word ptr es:[4Eh]
        shr cx,1
        shr cx,1
        shr cx,1
        shr cx,1
        add cx,0B800h
        cmp byte ptr OpCrArea9,0
        je Branch36
        mov dx,cx
        xor cx,cx
        shl dx,1
        rcl cx,1
        shl dx,1
        rcl cx,1
        shl dx,1
        rcl cx,1
        shl dx,1
        rcl cx,1
        push ax
        mov ax,7
        mov bx,word ptr OpCrArea10
        int 31h
        pop ax
        mov cx,word ptr OpCrArea10
Branch36:
        cmp al,3
        jbe Branch35
        mov byte ptr OpCrArea26,0
Branch35:
        mov word ptr OpCrArea28,cx
        mov word ptr OpCrArea34,cx
        cmp byte ptr OpCrArea2,1
        je Branch37
        mov byte ptr OpCrArea30,0
        retn
Branch37:
        mov es,cx
        xor di,di
        mov ax,0FE00h
        push bp
        int 10h                         ; Video BIOS
        pop bp
        xor al,al
        mov bx,es
        cmp bx,word ptr OpCrArea28
        je Branch38
        mov word ptr OpCrArea28,bx
        mov word ptr OpCrArea34,bx
        inc al
Branch38:
        mov byte ptr OpCrArea30,al
        mov al,byte ptr OpCrArea18
        retn
OpCrtUpdateOpCrt22 LABEL NEAR
        mov byte ptr OpCrArea14,dl
        mov byte ptr OpCrArea16,dh
        mov byte ptr OpCrArea15,cl
        mov byte ptr OpCrArea17,ch
        retn
OpCrtUpdateOpCrt23 LABEL NEAR
        xor dl,dl
        mov cl,dl
        mov dh,byte ptr OpCrArea21
        dec dh
        mov ch,byte ptr OpCrArea33
        call near ptr OpCrtUpdateOpCrt22
        retn
OpCrtUpdateOpCrt24 LABEL NEAR
        cmp byte ptr OpCrArea3,0
        je Branch39
        cmp byte ptr OpCrArea7,20h
        jne Branch39
        mov ah,6
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch39:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        push es
        push ds
        push dx
        mov dx,word ptr OpCrArea28
        mov es,dx
        mov ds,dx
        pop dx
        pop ds
        pop es
        mov byte ptr [bp-4],bh
        mov ah,byte ptr OpCrArea7
        mov byte ptr [bp-5],ah
        mov byte ptr OpCrArea7,20h
        mov ah,dh
        sub ah,ch
        inc ah
        cmp al,ah
        jbe Branch40
        mov al,ah
        jmp short Branch41
Branch40:
        or al,al
        jne Branch41
        mov al,ah
Branch41:
        mov byte ptr [bp-3],al
        sub ah,al
        mov byte ptr [bp-2],ah
        xor ah,ah
        mov al,dl
        sub al,cl
        inc al
        mov byte ptr [bp-1],al
        mov si,ax
        mov bx,word ptr OpCrArea21
        mov al,ch
        mul bx
        xor ch,ch
        add ax,cx
        shl ax,1
        mov di,ax
        shl si,1
        shl bx,1
        mov cx,bx
        sub bx,si
        xor ah,ah
        mov al,byte ptr [bp-3]
        mul cx
        mov si,di
        add si,ax
        mov al,byte ptr OpCrArea13
        mov dx,word ptr OpCrArea28
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch42
        cmp dh,0B8h
        jne Branch42
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch43
Branch44:
        mov cl,byte ptr [bp-1]
Branch45:
        cli
Branch46:
        in al,dx
        shr al,1
        jb Branch46
Branch47:
        in al,dx
        shr al,1
        jae Branch47
        movsw
        sti
        loop Branch45
        add di,bx
        add si,bx
        dec byte ptr [bp-2]
        jne Branch44
Branch43:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch48:
        mov cl,byte ptr [bp-1]
Branch49:
        cli
Branch50:
        in al,dx
        test al,8
        jne Branch51
        shr al,1
        jb Branch50
Branch52:
        in al,dx
        shr al,1
        jae Branch52
Branch51:
        xchg bx,ax
        stosw
        sti
        xchg bx,ax
        loop Branch49
        add di,si
        dec byte ptr [bp-3]
        jne Branch48
        jmp short Branch53
Branch42:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch54
Branch55:
        mov cl,dl
        rep movsw
        add di,bx
        add si,bx
        dec dh
        jne Branch55
Branch54:
        mov dh,byte ptr [bp-3]
Branch56:
        mov cl,dl
        rep stosw
        add di,bx
        dec dh
        jne Branch56
Branch53:
        mov sp,bp
        pop bp
        pop ds
        retn
Branch57:
        cmp byte ptr OpCrArea3,0
        je Branch58
        cmp byte ptr OpCrArea7,20h
        jne Branch58
        mov ah,7
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retn
Branch58:
        cld
        push ds
        push bp
        mov bp,sp
        sub sp,5
        mov byte ptr [bp-4],bh
        mov ah,byte ptr OpCrArea7
        mov byte ptr [bp-5],ah
        mov byte ptr OpCrArea7,20h
        mov bl,dh
        sub bl,ch
        inc bl
        cmp al,bl
        jbe Branch59
        mov al,bl
        jmp short Branch60
Branch59:
        or al,al
        jne Branch60
        mov al,bl
Branch60:
        mov byte ptr [bp-3],al
        sub bl,al
        mov byte ptr [bp-2],bl
        xor ah,ah
        mov al,dl
        sub al,cl
        inc al
        mov byte ptr [bp-1],al
        mov si,ax
        mov al,dh
        mov bx,word ptr OpCrArea21
        mul bx
        xor ch,ch
        add ax,cx
        shl ax,1
        mov di,ax
        shl si,1
        shl bx,1
        mov cx,bx
        add bx,si
        xor ah,ah
        mov al,byte ptr [bp-3]
        mul cx
        mov si,di
        sub si,ax
        mov al,byte ptr OpCrArea13
        mov dx,word ptr OpCrArea28
        mov es,dx
        mov ds,dx
        xor ch,ch
        shr al,1
        jae Branch61
        cmp dh,0B8h
        jne Branch61
        mov dx,3DAh
        cmp byte ptr [bp-2],0
        je Branch62
Branch63:
        mov cl,byte ptr [bp-1]
Branch64:
        cli
Branch65:
        in al,dx
        shr al,1
        jb Branch65
Branch66:
        in al,dx
        shr al,1
        jae Branch66
        movsw
        sti
        loop Branch64
        sub di,bx
        sub si,bx
        dec byte ptr [bp-2]
        jne Branch63
Branch62:
        mov si,bx
        mov bh,byte ptr [bp-4]
        mov bl,byte ptr [bp-5]
Branch67:
        mov cl,byte ptr [bp-1]
Branch68:
        cli
Branch69:
        in al,dx
        test al,8
        jne Branch70
        shr al,1
        jb Branch69
Branch71:
        in al,dx
        shr al,1
        jae Branch71
Branch70:
        mov ax,bx
        stosw
        sti
        loop Branch68
        sub di,si
        dec byte ptr [bp-3]
        jne Branch67
        jmp short Branch72
Branch61:
        mov dl,byte ptr [bp-1]
        mov dh,byte ptr [bp-2]
        mov ah,byte ptr [bp-4]
        mov al,byte ptr [bp-5]
        or dh,dh
        je Branch73
Branch74:
        mov cl,dl
        rep movsw
        sub di,bx
        sub si,bx
        dec dh
        jne Branch74
Branch73:
        mov dh,byte ptr [bp-3]
Branch75:
        mov cl,dl
        rep stosw
        sub di,bx
        dec dh
        jne Branch75
Branch72:
        mov sp,bp
        pop bp
        pop ds
        retn
        xor ax,ax
        retf 4
OpCrtUpdateOpCrt25 LABEL NEAR
        push di
        mov cl,al
        mov ch,byte ptr CostArea99
        cmp byte ptr ColoArea36,1
        jne Branch76
        cmp byte ptr OpCrArea26,1
        jne Branch76
        cmp byte ptr OpCrArea30,1
        jne Branch77
        push cx
        mov bh,byte ptr OpCrArea20
        mov ah,3
        push bp
        int 10h                         ; Video BIOS
        pop bp
        pop cx
        jmp short Branch78
Branch77:
        mov bx,word ptr BiosSeg
        mov es,bx
        xor bx,bx
        mov bl,byte ptr OpCrArea20
        shl bx,1
        mov dx,word ptr es:[bx+50h]
Branch78:
        mov al,dh
        xor dh,dh
        mul byte ptr OpCrArea21
        mov di,ax
        add di,dx
        shl di,1
        mov es,word ptr OpCrArea28
        cmp byte ptr OpCrArea13,0
        je Branch79
        mov dx,3DAh
        cli
Branch80:
        in al,dx
        test al,8
        jne Branch79
        shr al,1
        jb Branch80
Branch81:
        in al,dx
        shr al,1
        jae Branch81
Branch79:
        xchg cx,ax
        stosw
        sti
        xchg cx,ax
        jmp short Branch82
Branch76:
        mov al,cl
        mov bl,ch
        mov bh,byte ptr OpCrArea20
        mov cx,1
        mov ah,9
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch82:
        pop di
        retn
OpCrtUpdateOpCrt26 LABEL NEAR
        inc dh
        cmp dh,byte ptr OpCrArea17
        jbe Branch83
        dec dh
        push bx
        push cx
        push di
        push si
        push es
        push dx
        mov bh,byte ptr CostArea99
        mov cx,word ptr OpCrArea14
        mov dx,word ptr OpCrArea16
        mov al,1
        call near ptr OpCrtUpdateOpCrt24
        pop dx
        pop es
        pop si
        pop di
        pop cx
        pop bx
Branch83:
        retn
OpCrtUpdateOpCrt27 LABEL NEAR
        push di
        push si
        push bx
        push cx
        push dx
        push es
        push ax
        call near ptr OpCrtUpdateOpCrt17
        pop ax
        cmp al,0Dh
        je Branch84
        cmp al,0Ah
        je Branch85
        cmp al,8
        je Branch86
        cmp al,7
        je Branch87
        push dx
        call near ptr OpCrtUpdateOpCrt25
        pop dx
        inc dl
        cmp dl,byte ptr OpCrArea16
        jbe Branch88
        mov dl,byte ptr OpCrArea14
        jmp short Branch85
Branch87:
        mov ah,0Eh
        push bp
        int 10h                         ; Video BIOS
        pop bp
        jmp short Branch89
Branch86:
        cmp dl,byte ptr OpCrArea14
        je Branch89
        dec dl
        jmp short Branch88
Branch84:
        mov dl,byte ptr OpCrArea14
        jmp short Branch88
Branch85:
        call near ptr OpCrtUpdateOpCrt26
Branch88:
        call near ptr OpCrtUpdateOpCrt16
Branch89:
        pop es
        pop dx
        pop cx
        pop bx
        pop si
        pop di
        retn
Branch90:
        push cx
        mov cx,di
        sub cx,si
        jcxz Branch91
        push dx
        push di
        push ds
        push es
        mov al,bh
        xor bh,bh
        mul byte ptr OpCrArea21
        mov di,ax
        add di,bx
        shl di,1
        mov ah,byte ptr CostArea99
        mov al,byte ptr OpCrArea13
        mov bx,word ptr OpCrArea28
        push es
        pop ds
        mov es,bx
        cld
        or al,al
        je Branch92
        mov dx,3DAh
Branch93:
        lodsb
        mov bx,ax
        cli
Branch94:
        in al,dx
        test al,8
        jne Branch95
        shr al,1
        jb Branch94
Branch96:
        in al,dx
        shr al,1
        jae Branch96
Branch95:
        xchg bx,ax
        stosw
        sti
        xchg bx,ax
        loop Branch93
        jmp short Branch97
Branch92:
        lodsb
        stosw
        loop Branch92
Branch97:
        pop es
        pop ds
        pop di
        pop dx
Branch91:
        pop cx
        retn
Branch98:
        push es
        push di
        push cx
        call near ptr OpCrtUpdateOpCrt17
        pop cx
        pop di
        pop es
        mov bx,dx
        mov si,di
Branch99:
        mov al,byte ptr es:[di]
        cmp al,0Dh
        ja Branch100
        je Branch101
        cmp al,0Ah
        je Branch102
        cmp al,8
        je Branch103
        cmp al,7
        je Branch104
Branch100:
        inc di
        inc dl
        cmp dl,byte ptr OpCrArea16
        jbe Branch105
        call near ptr Branch90
        call near ptr OpCrtUpdateOpCrt26
        mov dl,byte ptr OpCrArea14
        jmp short Branch106
Branch104:
        call near ptr Branch90
        mov al,7
        call near ptr OpCrtUpdateOpCrt27
        jmp short Branch107
Branch103:
        call near ptr Branch90
        cmp dl,byte ptr OpCrArea14
        je Branch107
        dec dl
        jmp short Branch107
Branch102:
        call near ptr Branch90
        call near ptr OpCrtUpdateOpCrt26
        jmp short Branch107
Branch101:
        call near ptr Branch90
        mov dl,byte ptr OpCrArea14
Branch107:
        inc di
Branch106:
        mov si,di
        mov bx,dx
Branch105:
        loop Branch99
        call near ptr Branch90
        call near ptr OpCrtUpdateOpCrt16
        retn
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,word ptr es:[di+8]
        jcxz Branch108
        sub word ptr es:[di+8],cx
        les di,dword ptr es:[di+0Ch]
        mov byte ptr OpCrArea7,20h
        cmp byte ptr ColoArea36,1
        jne Branch109
        cmp byte ptr OpCrArea26,1
        jne Branch109
        call near ptr Branch98
        jmp short Branch108
Branch109:
        mov al,byte ptr es:[di]
        call near ptr OpCrtUpdateOpCrt27
        inc di
        loop Branch109
Branch108:
        call near ptr OpCrtUpdateOpCrt15
        xor ax,ax
        retf 4
        push bp
        mov bp,sp
        les di,dword ptr [bp+6]
        mov si,word ptr es:[di+8]
        mov cx,word ptr es:[di+4]
        dec cx
        dec cx
        push cx
        xor bx,bx
        les di,dword ptr es:[di+0Ch]
        mov ax,word ptr OpCrArea29
        or ax,ax
        je Branch110
        cmp ax,cx
        jbe Branch111
Branch110:
        mov word ptr OpCrArea29,cx
Branch111:
        mov byte ptr OpCrArea43,0
        push cs
        call near ptr OpCrtGetOpCrt9
        mov cx,1
        cmp al,8
        je Branch112
        cmp al,13h
        je Branch112
        cmp al,4
        je Branch113
        dec cx
        cmp al,1Bh
        je Branch112
        cmp al,7Fh
        je Branch112
        cmp al,1
        je Branch112
        cmp al,6
        je Branch113
        cmp al,1Ah
        je Branch114
        cmp al,0Dh
        je Branch115
        cmp al,20h
        jb Branch111
        cmp bx,word ptr OpCrArea29
        je Branch111
        mov byte ptr es:[bx+di],al
        call near ptr OpCrtUpdateOpCrt27
        inc bx
        cmp bx,si
        jbe Branch111
        mov si,bx
        jmp short Branch111
Branch116:
        les di,dword ptr [bp+6]
        pop cx
        mov word ptr OpCrArea29,cx
        xor ax,ax
        mov word ptr es:[di+8],ax
        mov word ptr es:[di+0Ah],bx
        mov sp,bp
        pop bp
        retf 4
Branch113:
        cmp bx,si
        je Branch111
        mov al,byte ptr es:[bx+di]
        cmp al,20h
        jb Branch111
        call near ptr OpCrtUpdateOpCrt27
        inc bx
        loop Branch113
Branch117:
        jmp short Branch111
Branch114:
        cmp byte ptr CheckSnow,0
        je Branch111
        mov byte ptr es:[bx+di],al
        inc bx
        jmp short Branch116
Branch112:
        or bx,bx
        je Branch117
        mov al,8
        call near ptr OpCrtUpdateOpCrt27
        mov al,20h
        call near ptr OpCrtUpdateOpCrt27
        mov al,8
        call near ptr OpCrtUpdateOpCrt27
        dec bx
        loop Branch112
        jmp near ptr Branch111
Branch115:
        mov al,0Dh
        call near ptr OpCrtUpdateOpCrt27
        mov al,0Ah
        call near ptr OpCrtUpdateOpCrt27
        mov word ptr es:[bx+di],0A0Dh
        inc bx
        inc bx
        jmp short Branch116
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov cx,855h
        mov bx,cx
        mov ax,0A51h
        cmp word ptr es:[di+2],0D7B1h
        je Branch118
        mov word ptr es:[di+2],0D7B2h
        mov ax,0A14h
        mov bx,ax
Branch118:
        mov word ptr es:[di+14h],ax
        mov word ptr es:[di+16h],cs
        mov word ptr es:[di+18h],bx
        mov word ptr es:[di+1Ah],cs
        mov word ptr es:[di+1Ch],cx
        mov word ptr es:[di+1Eh],cs
        xor ax,ax
        retf 4
AssignConsole LABEL FAR
        mov bx,sp
        les di,dword ptr ss:[bx+4]
        mov bx,0B25h
        mov word ptr es:[di+10h],bx
        mov word ptr es:[di+12h],cs
        mov word ptr es:[di+2],0D7B0h
        mov byte ptr es:[di+30h],0
        lea ax,OpCrArea[di]
        mov word ptr es:[di+0Eh],es
        mov word ptr es:[di+0Ch],ax
        mov ax,80h
        mov word ptr es:[di+4],ax
        dec ax
        dec ax
        mov word ptr OpCrArea29,ax
        retf 4
OpCrtUpdateOpCrt28 LABEL FAR
        call near ptr OpCrtUpdateOpCrt21
        call near ptr OpCrtUpdateOpCrt14
        call near ptr GetAdapterType
        mov byte ptr OpCrArea25,al
        mov byte ptr OpCrArea13,0
        cmp byte ptr OpCrArea40,1
        je Branch119
        cmp byte ptr OpCrArea23,1
        jne Branch119
        inc byte ptr OpCrArea13
Branch119:
        call near ptr OpCrtUpdateOpCrt23
        retf
OpCrtUpdateOpCrt29 LABEL FAR
        mov ax,word ptr BiosSeg
        mov es,ax
        mov di,6Ch
        mov al,byte ptr es:[di]
        sti
Branch120:
        cmp al,byte ptr es:[di]
        je Branch120
        xor dx,dx
        mov al,byte ptr es:[di]
        mov cx,0FFFFh
Branch121:
        call near ptr OpCrtUpdateOpCrt18
        jne Branch122
        inc dx
        jmp short Branch121
Branch122:
        mov ax,37h
        xchg cx,ax
        not ax
        div cx
        mov word ptr OpCrArea31,ax
        retf
OpCrtUpdateOpCrt30 LABEL NEAR
        xor al,al
        mov byte ptr OpCrArea43,al
        mov byte ptr OpCrArea19,al
        mov word ptr OpCrArea21,50h
        mov word ptr OpCrArea35,50h
        push cs
        call near ptr OpCrtUpdateOpCrt28
        mov byte ptr ColoArea36,0
        call near ptr OpCrtUpdateOpCrt17
        push dx
        mov byte ptr ColoArea36,1
        call near ptr OpCrtUpdateOpCrt17
        pop ax
        cmp ax,dx
        je Branch123
        mov byte ptr ColoArea36,0
Branch123:
        call near ptr OpCrtUpdateOpCrt20
        cmp byte ptr OpCrArea9,0
        jne Branch124
        mov dx,513h
        push ds
        mov ax,cs
        mov ds,ax
        mov ax,251Bh
        int 21h                         ; DOS services
        pop ds
        jmp short Branch125
Branch124:
        mov ax,303h
        mov si,523h
        mov di,0DC54h
        push ds
        pop es
        push cs
        pop ds
        int 31h
        push es
        pop ds
        mov ax,201h
        mov bl,1Bh
        int 31h
Branch125:
        push cs
        call near ptr OpCrtUpdateOpCrt29
        retn
        and byte ptr CostArea99,77h
        retf
        or byte ptr CostArea99,8
        retf
        mov al,byte ptr OpCrArea27
        mov byte ptr CostArea99,al
        retf
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        test al,0F0h
        je Branch126
        and al,0Fh
        or al,80h
Branch126:
        and byte ptr CostArea99,70h
        or byte ptr CostArea99,al
        call near ptr FlushScreen
        retf 2
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        and al,7
        mov cl,4
        shl al,cl
        and byte ptr CostArea99,8Fh
        or byte ptr CostArea99,al
        call near ptr FlushScreen
        retf 2
MoveCursor LABEL FAR
        mov bx,sp
        mov dh,byte ptr ss:[bx+4]
        dec dh
        add dh,byte ptr OpCrArea15
        jb Branch127
        cmp dh,byte ptr OpCrArea17
        ja Branch127
        mov dl,byte ptr ss:[bx+6]
        dec dl
        add dl,byte ptr OpCrArea14
        jb Branch127
        cmp dl,byte ptr OpCrArea16
        ja Branch127
        call near ptr OpCrtUpdateOpCrt16
Branch127:
        call near ptr FlushScreen
        retf 4
        mov bx,sp
        mov dh,byte ptr ss:[bx+4]
        dec dh
        mov dl,byte ptr ss:[bx+6]
        dec dl
        call near ptr OpCrtUpdateOpCrt16
        retf 4
CursorCol LABEL FAR
        call near ptr OpCrtUpdateOpCrt17
        sub dl,byte ptr OpCrArea14
        inc dl
        xor ah,ah
        mov al,dl
        retf
OpCrtGetOpCrt10 LABEL FAR
        call near ptr OpCrtUpdateOpCrt17
        sub dh,byte ptr OpCrArea15
        inc dh
        xor ah,ah
        mov al,dh
        retf
        call near ptr OpCrtUpdateOpCrt21
        call near ptr OpCrtUpdateOpCrt14
        xor ax,ax
        test word ptr OpCrArea18,100h
        je Branch128
        inc ax
Branch128:
        retf
OpCrtUpdateOpCrt31 LABEL FAR
        call near ptr OpCrtUpdateOpCrt14
        mov bx,sp
        mov ch,byte ptr ss:[bx+4]
        mov cl,byte ptr OpCrArea23
        cmp cl,3
        jb Branch129
        mov ax,1112h
        cmp ch,1
        je Branch130
        dec ax
        cmp cl,3
        je Branch130
        mov ax,1114h
Branch130:
        xor bl,bl
        push bp
        int 10h                         ; Video BIOS
        pop bp
        mov ax,word ptr BiosSeg
        mov es,ax
        mov di,87h
        shr ch,1
        jb Branch131
        and byte ptr es:[di],0FEh
        mov cx,607h
        jmp short Branch132
Branch131:
        or byte ptr es:[di],1
        mov cx,507h
Branch132:
        cmp byte ptr OpCrArea18,7
        je Branch133
        mov ah,1
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch133:
        call near ptr OpCrtUpdateOpCrt14
        mov ah,12h
        mov bl,20h
        push bp
        int 10h                         ; Video BIOS
        pop bp
Branch129:
        retf 2
        call near ptr OpCrtUpdateOpCrt21
        xor ah,ah
        retf
SetTextMode LABEL FAR
        mov bx,sp
        mov ax,word ptr BiosSeg
        mov es,ax
        and byte ptr es:[87h],0FEh
        mov ax,word ptr ss:[bx+4]
        push ax
        mov ah,0
        push bp
        int 10h                         ; Video BIOS
        pop bp
        pop ax
        test ax,100h
        je Branch134
        mov al,1
        push ax
        push cs
        call near ptr OpCrtUpdateOpCrt31
Branch134:
        call near ptr OpCrtUpdateOpCrt21
        call near ptr OpCrtUpdateOpCrt14
        call near ptr OpCrtUpdateOpCrt23
        cmp byte ptr OpCrArea26,0
        jne Branch135
        call near ptr OpCrtUpdateOpCrt20
Branch135:
        retf 2
SetWindow LABEL FAR
        call near ptr FlushScreen
        mov bx,sp
        mov dl,byte ptr ss:[bx+0Ah]
        mov dh,byte ptr ss:[bx+6]
        mov cl,byte ptr ss:[bx+8]
        mov ch,byte ptr ss:[bx+4]
        dec dl
        dec dh
        dec cl
        dec ch
        cmp cl,ch
        ja Branch136
        cmp dl,dh
        ja Branch136
        cmp dh,byte ptr OpCrArea21
        jae Branch136
        cmp ch,byte ptr OpCrArea22
        jae Branch136
        call near ptr OpCrtUpdateOpCrt22
        mov dx,word ptr OpCrArea14
        call near ptr OpCrtUpdateOpCrt16
Branch136:
        retf 8
ClearWindow LABEL FAR
        mov bh,byte ptr CostArea99
        mov cx,word ptr OpCrArea14
        mov dx,word ptr OpCrArea16
        xor al,al
        call near ptr OpCrtUpdateOpCrt24
        mov dx,word ptr OpCrArea14
        call near ptr OpCrtUpdateOpCrt16
        call near ptr FlushScreen
        retf
WaitMillis LABEL FAR
        mov bx,sp
        mov dx,word ptr ss:[bx+4]
        or dx,dx
        je Branch137
        mov ax,word ptr BiosSeg
        mov es,ax
        xor di,di
        mov al,byte ptr es:[di]
Branch138:
        mov cx,word ptr OpCrArea31
        call near ptr OpCrtUpdateOpCrt18
        dec dx
        jne Branch138
Branch137:
        retf 2
        mov bx,sp
        mov ch,byte ptr ss:[bx+6]
        mov cl,byte ptr ss:[bx+4]
        mov ah,1
        push bp
        int 10h                         ; Video BIOS
        pop bp
        retf 4
        call near ptr Branch32
        retf
        call near ptr Branch32
        xor al,al
        xchg ah,al
        retf
        call near ptr Branch32
        xor ah,ah
        retf
        call near ptr OpCrtUpdateOpCrt17
        inc dl
        xor ah,ah
        mov al,dl
        retf
        call near ptr OpCrtUpdateOpCrt17
        inc dh
        xor ah,ah
        mov al,dh
        retf
        call near ptr OpCrtUpdateOpCrt17
        inc dl
        inc dh
        mov ax,dx
        retf
        cmp byte ptr OpCrArea6,1
        jne Branch139
        mov ah,12h
        int 16h                         ; Keyboard BIOS
        jmp short Branch140
Branch139:
        mov ah,2
        int 16h                         ; Keyboard BIOS
Branch140:
        xor ah,ah
        retf
        mov bx,sp
        xor dx,dx
        cmp byte ptr OpCrArea6,1
        jne Branch141
        mov ah,11h
        int 16h                         ; Keyboard BIOS
        je Branch142
        cmp al,0E0h
        jne Branch143
        xor al,al
        jmp short Branch143
Branch141:
        mov ah,1
        int 16h                         ; Keyboard BIOS
        je Branch142
Branch143:
        inc dx
        les di,dword ptr ss:[bx+4]
        mov word ptr es:[di],ax
Branch142:
        mov ax,dx
        retf 4
StartTone LABEL FAR
        mov bx,sp
        mov bx,word ptr ss:[bx+4]
        mov ax,34DCh
        mov dx,12h
        cmp dx,bx
        jae Branch144
        div bx
        mov bx,ax
        in al,61h
        test al,3
        jne Branch145
        or al,3
        out 61h,al
        mov al,0B6h
        out 43h,al
Branch145:
        mov al,bl
        out 42h,al
        mov al,bh
        out 42h,al
Branch144:
        retf 2
StopTone LABEL FAR
        in al,61h
        and al,0FCh
        out 61h,al
        retf
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        mov ah,5
        push bp
        int 10h                         ; Video BIOS
        pop bp
        call near ptr OpCrtUpdateOpCrt21
        retf 2
        call near ptr OpCrtUpdateOpCrt17
        mov cx,dx
        mov dl,byte ptr OpCrArea16
        mov bh,byte ptr CostArea99
        xor al,al
        call near ptr OpCrtUpdateOpCrt24
        retf
Branch146:
        call near ptr OpCrtUpdateOpCrt17
        mov ch,dh
        mov cl,byte ptr OpCrArea14
        mov dx,word ptr OpCrArea16
        mov bh,byte ptr CostArea99
        mov al,1
        cmp ch,dh
        jne Branch147
        xor al,al
Branch147:
        retn
        call near ptr Branch146
        call near ptr Branch57
        retf
        call near ptr Branch146
        call near ptr OpCrtUpdateOpCrt24
        retf
Branch148:
        mov bx,sp
        mov cl,byte ptr ss:[bx+0Eh]
        dec cl
        mov ch,byte ptr ss:[bx+0Ch]
        dec ch
        mov dl,byte ptr ss:[bx+0Ah]
        dec dl
        mov dh,byte ptr ss:[bx+8]
        dec dh
        mov al,byte ptr ss:[bx+6]
        mov bh,byte ptr CostArea99
        cmp ch,dh
        jne Branch149
        xor al,al
Branch149:
        retn
        call near ptr Branch148
        call near ptr OpCrtUpdateOpCrt24
        retf 10
        call near ptr Branch148
        call near ptr Branch57
        retf 10
        call near ptr OpCrtUpdateOpCrt19
        retf
        call near ptr OpCrtUpdateOpCrt19
        mov al,ah
        retf

CODE    ENDS
        END
