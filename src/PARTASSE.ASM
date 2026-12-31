; Low-level services.
.286
DATA    SEGMENT WORD PUBLIC
        EXTRN PartArea2:BYTE
        EXTRN PartArea3:BYTE
        EXTRN PartArea14:BYTE
        EXTRN PartArea15:BYTE
DATA    ENDS
CODE    SEGMENT BYTE PUBLIC
        ASSUME CS:CODE,DS:DATA
        PUBLIC PartAsseUpdatePartAsse2
        PUBLIC GetPartAsse
        PUBLIC PartAsseGetPartAsse

Branch:
        xor ax,ax
        mov cl,al
        mov bh,al
        dec ch
        shr cx,1
        mov di,cx
        shr di,1
        shr di,1
        add di,cx
        dec bx
        shl bx,1
        add di,bx
        mov es,word ptr PartArea2
        retn
        push bp
        mov bp,sp
        push ds
        mov ch,byte ptr [bp+0Ah]
        mov bl,byte ptr [bp+8]
        call near ptr Branch
        mov cl,byte ptr PartArea3
        lds si,dword ptr [bp+0Ch]
        cld
        lodsb
        xchg cx,ax
        jcxz Branch2
        mov ah,byte ptr [bp+6]
        rcr al,1
        jae Branch3
        mov dx,3DAh
Branch4:
        lodsb
        mov bx,ax
Branch5:
        in al,dx
        test al,8
        jne Branch6
        rcr al,1
        jb Branch5
Branch7:
        in al,dx
        rcr al,1
        jae Branch7
Branch6:
        mov ax,bx
        stosw
        loop Branch4
        jmp short Branch2
        nop
Branch3:
        lodsb
        stosw
        loop Branch3
Branch2:
        pop ds
        mov sp,bp
        pop bp
        retf 10
        push bp
        mov bp,sp
        push ds
        mov ch,byte ptr [bp+8]
        mov bl,byte ptr [bp+6]
        call near ptr Branch
        mov cl,byte ptr PartArea3
        lds si,dword ptr [bp+0Ah]
        cld
        lodsb
        xchg cx,ax
        jcxz Branch8
        rcr al,1
        jae Branch9
        mov dx,3DAh
Branch10:
        lodsb
        mov ah,al
Branch11:
        in al,dx
        test al,8
        jne Branch12
        rcr al,1
        jb Branch11
Branch13:
        in al,dx
        rcr al,1
        jae Branch13
Branch12:
        mov al,ah
        stosb
        sti
        inc di
        loop Branch10
        jmp short Branch8
        nop
Branch9:
        movsb
        inc di
        loop Branch9
Branch8:
        pop ds
        mov sp,bp
        pop bp
        retf 8
        push bp
        mov bp,sp
        mov ch,byte ptr [bp+0Ah]
        mov bl,byte ptr [bp+8]
        call near ptr Branch
        inc di
        cld
        mov cx,word ptr [bp+0Ch]
        jcxz Branch14
        mov al,byte ptr [bp+6]
        cmp byte ptr PartArea3,1
        jne Branch15
        mov ah,al
        mov dx,3DAh
Branch16:
        in al,dx
        test al,8
        jne Branch17
        rcr al,1
        jb Branch16
Branch18:
        in al,dx
        rcr al,1
        jae Branch18
Branch17:
        mov al,ah
        stosb
        sti
        inc di
        loop Branch16
        jmp short Branch14
        nop
Branch15:
        stosb
        inc di
        loop Branch15
Branch14:
        mov sp,bp
        pop bp
        retf 8
        push bp
        mov bp,sp
        mov bx,ds
        mov al,byte ptr PartArea3
        les di,dword ptr [bp+8]
        lds si,dword ptr [bp+0Ch]
        mov cx,word ptr [bp+6]
        cld
        rcr al,1
        jae Branch19
        mov dx,3DAh
Branch20:
        in al,dx
        test al,8
        jne Branch21
        rcr al,1
        jb Branch20
Branch22:
        in al,dx
        rcr al,1
        jae Branch22
Branch21:
        lodsw
        sti
        stosw
        loop Branch20
        jmp short Branch23
        nop
Branch19:
        rep movsw
Branch23:
        mov ds,bx
        mov sp,bp
        pop bp
        retf 10
        push bp
        mov bp,sp
        push ds
        mov al,byte ptr PartArea3
        les di,dword ptr [bp+8]
        lds si,dword ptr [bp+0Ch]
        mov cx,word ptr [bp+6]
        cld
        rcr al,1
        jae Branch24
        mov dx,3DAh
Branch25:
        lodsw
        mov bx,ax
Branch26:
        in al,dx
        test al,8
        jne Branch27
        rcr al,1
        jb Branch26
Branch28:
        in al,dx
        rcr al,1
        jae Branch28
Branch27:
        mov ax,bx
        stosw
        sti
        loop Branch25
        jmp short Branch29
        nop
Branch24:
        rep movsw
Branch29:
        pop ds
        mov sp,bp
        pop bp
        retf 10
PartAsseUpdatePartAsse2 LABEL NEAR
        mov ah,0Fh
        int 10h                         ; Video BIOS
        mov byte ptr PartArea14,al
        retn
GetPartAsse LABEL FAR
        call near ptr PartAsseUpdatePartAsse2
        mov byte ptr PartArea15,4
        mov cx,0FFFFh
        mov ax,1C00h
        int 10h                         ; Video BIOS
        cmp al,1Ch
        je Branch30
        mov byte ptr PartArea15,3
        mov bl,32h
        mov ax,1200h
        int 10h                         ; Video BIOS
        cmp al,12h
        je Branch30
        mov byte ptr PartArea15,2
        mov bx,0FF10h
        mov cx,0FFFFh
        mov ax,1200h
        int 10h                         ; Video BIOS
        xor al,al
        cmp cx,0FFFFh
        je Branch31
        cmp bh,1
        ja Branch31
        cmp bh,1
        je Branch32
        cmp byte ptr PartArea14,7
        je Branch31
        jmp short Branch30
Branch32:
        cmp byte ptr PartArea14,7
        jne Branch31
Branch30:
        mov al,byte ptr PartArea15
        retf
Branch31:
        mov byte ptr PartArea15,1
        cmp byte ptr PartArea14,7
        jne Branch30
        mov byte ptr PartArea15,0
        jmp short Branch30
PartAsseGetPartAsse LABEL FAR
        call near ptr PartAsseUpdatePartAsse2
        retf

CODE    ENDS
        END
