; Mouse.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN MousArea:BYTE
        EXTRN MousArea2:BYTE
        EXTRN MousArea3:BYTE
        EXTRN MousArea4:BYTE
        EXTRN MousArea5:BYTE
        EXTRN DownArea5:BYTE
        EXTRN MouseKeys:BYTE
        EXTRN MousArea8:BYTE
        EXTRN MousArea9:BYTE
        EXTRN MousArea10:BYTE
        EXTRN MousArea11:BYTE
        EXTRN MousArea12:BYTE
        EXTRN MousArea13:BYTE
        EXTRN MousArea14:BYTE
        EXTRN MousArea16:BYTE
        EXTRN OpCrArea21:BYTE
        EXTRN OpCrArea22:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        PUBLIC MousAsseUpdateMousAsse8
        PUBLIC MousAsseUpdateMousAsse9
        PUBLIC MousAsseUpdateMousAsse10
        PUBLIC MousAsseUpdateMousAsse11
        PUBLIC MousAsseUpdateMousAsse12
        PUBLIC MousAsseUpdateMousAsse13
        PUBLIC MousAsseUpdateMousAsse14
        PUBLIC MousAsseUpdateMousAsse15
        PUBLIC MousAsseUpdateMousAsse16
        PUBLIC MousAsseUpdateMousAsse17
        PUBLIC MousAsseGetMousAsse3
        PUBLIC MousAsseGetMousAsse4
        PUBLIC MousAsseUpdateMousAsse18
        PUBLIC MousAsseGetMousAsse5

MousAsseUpdateMousAsse8 LABEL FAR
        mov byte ptr MousArea10,0
        mov byte ptr MousArea8,0
        mov byte ptr MousArea16,0
        mov byte ptr MousArea9,0
        mov word ptr MousArea2,0
        mov word ptr MousArea,0
        mov byte ptr MousArea3,0
        mov byte ptr MousArea4,0
        mov byte ptr MousArea5,0
        mov ax,3533h
        int 21h                         ; DOS services
        mov ax,es
        or bx,ax
        je Branch
        mov ax,0
        int 33h                         ; Mouse driver
        cmp ax,0FFFFh
        jne Branch
        inc byte ptr MousArea8
        mov byte ptr MousArea9,bl
Branch:
        retf
MousAsseUpdateMousAsse9 LABEL FAR
        cmp byte ptr MousArea8,1
        je Branch2
        xor ax,ax
        retf
Branch2:
        mov byte ptr MousArea10,1
        mov ax,1
        int 33h                         ; Mouse driver
        retf
MousAsseUpdateMousAsse10 LABEL FAR
        mov byte ptr MousArea10,0
        cmp byte ptr MousArea8,1
        je Branch3
        xor ax,ax
        retf
Branch3:
        mov ax,2
        int 33h                         ; Mouse driver
        retf
MousAsseUpdateMousAsse11 LABEL NEAR
        dec bl
        mov al,8
        mul bl
        retn
MousAsseUpdateMousAsse12 LABEL NEAR
        dec bl
        mov al,8
        cmp byte ptr OpCrArea21,50h
        jae Branch4
        mov al,10h
Branch4:
        mul bl
        retn
        retn
MousAsseUpdateMousAsse13 LABEL NEAR
        push bx
        cmp ax,0
        jg Branch5
        mov al,byte ptr MousArea12
        jmp short Branch6
Branch5:
        mov bl,8
        div bl
Branch6:
        sub al,byte ptr MousArea12
        inc al
        pop bx
        retn
MousAsseUpdateMousAsse14 LABEL NEAR
        push bx
        cmp ax,0
        jg Branch7
        mov al,byte ptr MousArea11
        jmp short Branch8
Branch7:
        mov bl,8
        cmp byte ptr OpCrArea21,50h
        jae Branch9
        mov bl,10h
Branch9:
        div bl
Branch8:
        sub al,byte ptr MousArea11
        inc al
        pop bx
        retn
MousAsseUpdateMousAsse15 LABEL FAR
        cmp byte ptr MousArea8,1
        je Branch10
        xor ax,ax
        retf 8
Branch10:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+0Ch]
        dec bl
        mov bh,byte ptr [bp+8]
        dec bh
        cmp bl,bh
        ja Branch11
        cmp bh,byte ptr OpCrArea21
        jae Branch11
        mov al,byte ptr [bp+0Ah]
        dec al
        mov ah,byte ptr [bp+6]
        dec ah
        cmp al,ah
        ja Branch11
        cmp ah,byte ptr OpCrArea22
        jae Branch11
        mov byte ptr MousArea11,bl
        mov byte ptr MousArea12,al
        inc bh
        mov byte ptr MousArea13,bh
        inc ah
        mov byte ptr MousArea14,ah
        inc bl
        call near ptr MousAsseUpdateMousAsse12
        mov cx,ax
        mov bl,byte ptr [bp+8]
        call near ptr MousAsseUpdateMousAsse12
        mov dx,ax
        mov ax,7
        int 33h                         ; Mouse driver
        mov bl,byte ptr [bp+0Ah]
        call near ptr MousAsseUpdateMousAsse11
        mov cx,ax
        mov bl,byte ptr [bp+6]
        call near ptr MousAsseUpdateMousAsse11
        mov dx,ax
        mov ax,8
        int 33h                         ; Mouse driver
Branch11:
        mov sp,bp
        pop bp
        retf 8
        cmp byte ptr MousArea8,1
        je Branch12
        xor ax,ax
        retf
Branch12:
        xor bx,bx
        mov ax,15h
        int 33h                         ; Mouse driver
        mov ax,bx
        retf
        cmp byte ptr MousArea8,1
        je Branch13
        xor ax,ax
        retf 4
Branch13:
        push bp
        mov bp,sp
        les dx,dword ptr [bp+6]
        mov ax,16h
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
        cmp byte ptr MousArea8,1
        je Branch14
        xor ax,ax
        retf 4
Branch14:
        push bp
        mov bp,sp
        les dx,dword ptr [bp+6]
        mov ax,17h
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
MousAsseUpdateMousAsse16 LABEL FAR
        cmp byte ptr MousArea8,1
        je Branch15
        xor ax,ax
        retf 6
Branch15:
        push bp
        mov bp,sp
        mov cx,word ptr [bp+0Ah]
        les dx,dword ptr [bp+6]
        mov ax,0Ch
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 6
MousAsseUpdateMousAsse17 LABEL FAR
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        push ds
        push es
        push bp
        mov si,DATA
        mov ds,si
        push ax
        cmp al,1
        je Branch16
        and al,0FEh
Branch16:
        mov byte ptr MousArea4,al
        mov byte ptr MousArea5,bl
        mov ax,cx
        call near ptr MousAsseUpdateMousAsse14
        mov byte ptr DownArea5,al
        mov ax,dx
        call near ptr MousAsseUpdateMousAsse13
        mov byte ptr MouseKeys,al
        pop ax
        test byte ptr MousArea3,al
        je Branch17
        les di,dword ptr MousArea
        mov si,es
        or si,di
        je Branch17
        call dword ptr MousArea
Branch17:
        pop bp
        pop es
        pop ds
        pop di
        pop si
        pop dx
        pop cx
        pop bx
        pop ax
        retf
        cmp byte ptr MousArea8,1
        je Branch18
        xor ax,ax
        retf 12
Branch18:
        push bp
        mov bp,sp
        mov ax,3
        int 33h                         ; Mouse driver
        mov al,bl
        les di,dword ptr [bp+6]
        stosb
        mov ax,cx
        call near ptr MousAsseUpdateMousAsse14
        les di,dword ptr [bp+0Eh]
        stosb
        mov ax,dx
        call near ptr MousAsseUpdateMousAsse13
        les di,dword ptr [bp+0Ah]
        stosb
        mov sp,bp
        pop bp
        retf 12
MousAsseGetMousAsse3 LABEL FAR
        cmp byte ptr MousArea8,1
        je Branch19
        xor ax,ax
        retf
Branch19:
        mov ax,3
        int 33h                         ; Mouse driver
        mov ax,cx
        call near ptr MousAsseUpdateMousAsse14
        mov byte ptr DownArea5,al
        retf
MousAsseGetMousAsse4 LABEL FAR
        cmp byte ptr MousArea8,1
        je Branch20
        xor ax,ax
        retf
Branch20:
        mov ax,3
        int 33h                         ; Mouse driver
        mov ax,dx
        call near ptr MousAsseUpdateMousAsse13
        mov byte ptr MouseKeys,al
        retf
MousAsseUpdateMousAsse18 LABEL FAR
        cmp byte ptr MousArea8,1
        je Branch21
        xor ax,ax
        retf 4
Branch21:
        push bp
        mov bp,sp
        mov cl,byte ptr [bp+6]
        add cl,byte ptr MousArea12
        cmp cl,byte ptr MousArea14
        ja Branch22
        mov bl,byte ptr [bp+8]
        add bl,byte ptr MousArea11
        cmp bl,byte ptr MousArea13
        ja Branch22
        call near ptr MousAsseUpdateMousAsse12
        mov bl,cl
        mov cx,ax
        call near ptr MousAsseUpdateMousAsse11
        mov dx,ax
        mov ax,4
        int 33h                         ; Mouse driver
        push cs
        call near ptr MousAsseGetMousAsse3
        push cs
        call near ptr MousAsseGetMousAsse4
Branch22:
        mov sp,bp
        pop bp
        retf 4
        cmp byte ptr MousArea8,1
        je Branch23
        xor ax,ax
        retf 14
Branch23:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+12h]
        dec bl
        xor bh,bh
        mov ax,5
        int 33h                         ; Mouse driver
        les di,dword ptr [bp+0Eh]
        mov word ptr es:[di],bx
        mov ax,cx
        call near ptr MousAsseUpdateMousAsse14
        les di,dword ptr [bp+0Ah]
        stosb
        mov ax,dx
        call near ptr MousAsseUpdateMousAsse13
        les di,dword ptr [bp+6]
        stosb
        xor al,al
        or bx,bx
        je Branch24
        inc al
Branch24:
        mov sp,bp
        pop bp
        retf 14
MousAsseGetMousAsse5 LABEL FAR
        cmp byte ptr MousArea8,1
        je Branch25
        xor ax,ax
        retf 14
Branch25:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+12h]
        dec bl
        xor bh,bh
        mov ax,6
        int 33h                         ; Mouse driver
        les di,dword ptr [bp+0Eh]
        mov word ptr es:[di],bx
        mov ax,cx
        call near ptr MousAsseUpdateMousAsse14
        les di,dword ptr [bp+0Ah]
        stosb
        mov ax,dx
        call near ptr MousAsseUpdateMousAsse13
        les di,dword ptr [bp+6]
        stosb
        xor al,al
        or bx,bx
        je Branch26
        inc al
Branch26:
        mov sp,bp
        pop bp
        retf 14
        xor bx,bx
        jmp short Branch27
        mov bx,1
Branch27:
        cmp byte ptr MousArea8,1
        je Branch28
        xor ax,ax
        retf 4
Branch28:
        push bp
        mov bp,sp
        mov cx,word ptr [bp+8]
        mov dx,word ptr [bp+6]
        mov ax,0Ah
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
        cmp byte ptr MousArea8,1
        je Branch29
        xor ax,ax
        retf 8
Branch29:
        push bp
        mov bp,sp
        mov ax,0Bh
        int 33h                         ; Mouse driver
        les di,dword ptr [bp+0Ah]
        mov word ptr es:[di],cx
        les di,dword ptr [bp+6]
        mov word ptr es:[di],dx
        mov sp,bp
        pop bp
        retf 8
        cmp byte ptr MousArea8,1
        je Branch30
        xor ax,ax
        retf 4
Branch30:
        push bp
        mov bp,sp
        mov ax,7FFFh
        mov cx,word ptr [bp+8]
        and cx,ax
        mov dx,word ptr [bp+6]
        and dx,ax
        mov ax,0Fh
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 4
        cmp byte ptr MousArea8,1
        je Branch31
        xor ax,ax
        retf 2
Branch31:
        push bp
        mov bp,sp
        mov bl,byte ptr [bp+6]
        xor bh,bh
        mov ax,1Dh
        int 33h                         ; Mouse driver
        mov sp,bp
        pop bp
        retf 2
        cmp byte ptr MousArea8,1
        je Branch32
        xor ax,ax
        retf
Branch32:
        mov ax,1Eh
        int 33h                         ; Mouse driver
        mov ax,bx
        retf

CODE    ENDS
        END
