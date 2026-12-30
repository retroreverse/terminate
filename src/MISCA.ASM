; Low-level services for ApmiApmo.
code    segment byte public
        assume  cs:code,ds:data
        public  ApmiApmoUpdateApmiApmo3
        public  UpdateApmiApmo2
        public  UpdateApmiApmo3
        public  UpdateApmiApmo4
        public  ApmiApmoUpdateApmiApmo4
code    ends
data    segment word public
        extrn   DosLower:byte
        extrn   OpCrArea8:byte
        extrn   miApArea3:byte
        extrn   miApArea4:word
        extrn   miApArea5:word
data    ends
code    segment byte public
; Apmi Apmo Update Apmi Apmo.
ApmiApmoUpdateApmiApmo3:
        push bp
        mov bp,sp
        sub sp,22h
        mov ah,30h
        int 21h                         ; DOS services
        cmp al,2
        jbe Branch
        mov ax,3800h
        mov dx,sp
        push ds
        push ss
        pop ds
        int 21h                         ; DOS services
        pop ds
        jb Branch
        mov ax,word ptr [bp-0Eh]
        mov word ptr miApArea5,ax
        mov ax,word ptr [bp-10h]
        mov word ptr miApArea4,ax
Branch:
        mov sp,bp
        pop bp
        retn
Branch2:
        push bx
        cmp al,80h
        jb Branch3
        cmp al,0A5h
        ja Branch4
        sub al,80h
        mov bx,offset miApArea3
        push ds
        push ax
        mov ax,seg data
        mov ds,ax
        pop ax
        xlatb
        pop ds
        jmp short Branch4
Branch3:
        cmp al,61h
        jb Branch4
        cmp al,7Ah
        ja Branch4
        sub al,20h
Branch4:
        pop bx
        retf
; Update Apmi Apmo.
UpdateApmiApmo2:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        push cs
        call Branch2
        retf 2
Branch5:
        push bx
        cmp al,80h
        jb Branch6
        cmp al,0A5h
        ja Branch7
        sub al,80h
        mov bx,offset DosLower
        push ds
        push ax
        mov ax,seg data
        mov ds,ax
        pop ax
        xlatb
        pop ds
        jmp short Branch7
Branch6:
        cmp al,41h
        jb Branch7
        cmp al,5Ah
        ja Branch7
        add al,20h
Branch7:
        pop bx
        retf
Branch8:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        push cs
        call Branch5
        retf 2
; Update Apmi Apmo.
UpdateApmiApmo3:
        mov dx,offset Branch5
        jmp short Branch9
; Update Apmi Apmo.
UpdateApmiApmo4:
        mov dx,offset Branch2
Branch9:
        mov bx,sp
        push ds
        cld
        lds si,dword ptr ss:[bx+4]
        les di,dword ptr ss:[bx+8]
        lodsb
        stosb
        xor ch,ch
        mov cl,al
        jcxz Branch10
Branch11:
        lodsb
        push cs
        call dx
        stosb
        loop Branch11
Branch10:
        pop ds
        retf 4
; Apmi Apmo Update Apmi Apmo.
ApmiApmoUpdateApmiApmo4:
        push bp
        mov bp,sp
        push ds
        mov al,byte ptr OpCrArea8
        lds si,dword ptr [bp+0Ch]
        les di,dword ptr [bp+8]
        mov cx,word ptr [bp+6]
        jcxz Branch12
        mov dx,ds
        mov bx,es
        cmp al,1
        jb Branch13
        cmp bx,dx
        je Branch14
        jmp short Branch15
Branch13:
        cmp bx,dx
        je Branch14
        push cx
        mov ax,si
        mov cl,4
        shr ax,cl
        add dx,ax
        and si,0Fh
        mov ax,di
        mov cl,4
        shr ax,cl
        add bx,ax
        and di,0Fh
        pop cx
        mov ds,dx
        mov es,bx
        cmp dx,bx
        ja Branch15
        jb Branch16
Branch14:
        cmp si,di
        ja Branch15
Branch16:
        std
        add si,cx
        add di,cx
        dec si
        dec di
        test di,1
        jne Branch17
        movsb
        dec cx
Branch17:
        dec si
        dec di
        shr cx,1
        rep movsw
        jae Branch12
        inc si
        inc di
        jmp short Branch18
Branch15:
        cld
        test di,1
        je Branch19
        movsb
        dec cx
Branch19:
        shr cx,1
        rep movsw
        jae Branch12
Branch18:
        movsb
Branch12:
        pop ds
        pop bp
        retf 0Ah
code    ends
        end
