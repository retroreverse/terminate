; Swap to EMS, XMS or disk while the child runs.
code    segment byte public
        assume  cs:code,ds:data
        public  SwapAndExec
        public  SetSwapMessages
        public  EmsInstalled
        public  LinearAddress
        public  EmsPageFrame
        public  AllocEmsPages
        public  FreeEmsPages
code    ends
data    segment word public
        extrn   ExecFlag:word
        extrn   SwapBytes:word
        extrn   SwapSizeHi:word
        extrn   SwapToEms:byte
        extrn   SwapToDisk:byte
        extrn   SwapToXms:byte
        extrn   ExecNum:word
        extrn   ExecNum2:word
        extrn   ExecFlag4:word
        extrn   XmsDNum:word
        extrn   XmsDNum2:word
        extrn   PrefixSeg:word
        extrn   DosError:word
data    ends
code    segment byte public
Saved   dw 0
Saved2   dw 0
Saved3   dw 0
Saved4   dw 0
Saved5   dw 0
Saved6   dw 0
Saved7   dw 0
Saved8   dw 0
Saved9   dw 0
Saved10   dw 0
Saved11   db 0
Saved12   db 0
Saved13   dw 0
Saved14   dw 0

; Ignore Interrupt.
IgnoreInterrupt:
        iret
Saved15   dw 0
Saved16   dw 0
Saved17   dw 0
Saved18   dw 0
Saved19   dw 0
Saved20   dw 0
Saved21   dw 0
Saved22   dw 0
Saved23   dw 0
Saved24   dw 0
Saved25   dw 0
Saved26   dw 0
Saved27   dw 0
Saved28   dw 0
        db 512 dup (0)
Saved29   db 16 dup (0)
Saved30   db 'Please wait....'
Saved31   db 0Dh,'               ',0Dh
Saved32   db 0Dh,0Ah,'Reloading.....'
Saved33   db 0Dh,'              ',0Dh
Saved34   db 1

; Save the parent and give its memory to DOS.
SwapAndExec:
        push bp
        mov bp,sp
        les di,dword ptr [bp+6]
        mov word ptr cs:Saved20,di
        mov word ptr cs:Saved21,es
        les di,dword ptr [bp+0Ah]
        mov word ptr cs:Saved18,di
        mov word ptr cs:Saved19,es
        mov word ptr cs:Saved16,sp
        mov word ptr cs:Saved17,ss
        mov word ptr cs:Saved15,ds
        mov ax,word ptr SwapBytes
        mov word ptr cs:Saved,ax
        mov ax,word ptr SwapSizeHi
        mov word ptr cs:Saved2,ax
        mov ax,word ptr ExecNum
        mov word ptr cs:Saved3,ax
        mov ax,word ptr ExecNum2
        mov word ptr cs:Saved4,ax
        mov ax,word ptr ExecFlag4
        mov word ptr cs:Saved5,ax
        mov ax,word ptr PrefixSeg
        mov word ptr cs:Saved6,ax
        mov word ptr cs:Saved7,1
        push ds
        push cs
        pop ds
        mov ax,351Bh
        int 21h                         ; DOS services
        mov word ptr ds:Saved23,bx
        mov word ptr ds:Saved24,es
        mov ax,3523h
        int 21h                         ; DOS services
        mov word ptr ds:Saved25,bx
        mov word ptr ds:Saved26,es
        mov ax,251Bh
        mov dx,offset IgnoreInterrupt
        int 21h                         ; DOS services
        mov al,23h
        int 21h                         ; DOS services
        cmp byte ptr ds:Saved34,1
        jne Branch
        mov ah,40h
        mov bx,2
        mov cx,0Fh
        mov dx,offset Saved30
        int 21h                         ; DOS services
Branch:
        pop ds
        mov ax,word ptr SwapBytes
        mov word ptr cs:Saved8,ax
        mov ax,word ptr SwapSizeHi
        mov word ptr cs:Saved9,ax
        mov byte ptr cs:Saved11,0
        mov byte ptr cs:Saved12,0
        cmp byte ptr SwapToEms,0
        je Branch2
        jmp short Branch3
        nop
Branch2:
        cmp byte ptr SwapToXms,0
        je Branch4
        jmp near ptr Branch5
Branch4:
        cmp byte ptr SwapToDisk,0
        jne Branch6
        jmp near ptr Branch7
Branch6:
        push cs
        pop ds
        mov bx,word ptr cs:Saved5
        mov ax,4200h
        xor cx,cx
        xor dx,dx
        int 21h                         ; DOS services
        jae Branch8
        jmp near ptr Branch7
Branch8:
        mov cx,8000h
        cmp word ptr cs:Saved9,0
        jne Branch9
        cmp word ptr cs:Saved8,8000h
        jae Branch9
        mov cx,word ptr cs:Saved8
Branch9:
        sub word ptr cs:Saved8,cx
        sbb word ptr cs:Saved9,0
        mov dx,offset SetSwapMessages
        mov ah,40h
        int 21h                         ; DOS services
        jb Branch10
        cmp ax,cx
        je Branch11
Branch10:
        jmp near ptr Branch7
Branch11:
        mov ax,ds
        add ax,800h
        mov ds,ax
        mov ax,word ptr cs:Saved8
        or ax,word ptr cs:Saved9
        jne Branch8
        mov ah,45h
        int 21h                         ; DOS services
        jb Branch12
        mov bx,ax
        mov ah,3Eh
        int 21h                         ; DOS services
Branch12:
        jmp near ptr Branch13
Branch3:
        mov es,word ptr ExecNum2
        mov dx,word ptr ExecNum
        mov ah,47h
        int 67h                         ; Expanded memory manager
        xor bx,bx
        mov ax,cs
        mov ds,ax
Branch14:
        mov ax,4400h
        int 67h                         ; Expanded memory manager
        or ah,ah
        je Branch15
        jmp near ptr Branch7
Branch15:
        mov cx,4000h
        cmp word ptr cs:Saved9,0
        jne Branch16
        cmp word ptr cs:Saved8,4000h
        jae Branch16
        mov cx,word ptr cs:Saved8
Branch16:
        sub word ptr cs:Saved8,cx
        sbb word ptr cs:Saved9,0
        xor di,di
        mov si,offset SetSwapMessages
        cld
        shr cx,1
        jae Branch17
        movsb
Branch17:
        rep movsw
        inc bx
        mov ax,ds
        add ax,400h
        mov ds,ax
        mov ax,word ptr cs:Saved8
        or ax,word ptr cs:Saved9
        jne Branch14
        mov byte ptr cs:Saved11,1
        jmp short Branch13
        nop
Branch5:
        mov ax,word ptr XmsDNum
        mov word ptr cs:Saved13,ax
        mov ax,word ptr XmsDNum2
        mov word ptr cs:Saved14,ax
        mov ax,cs
        mov es,ax
        mov bx,offset SetSwapMessages
        mov di,offset Saved29
        mov si,di
        cld
        mov ax,word ptr cs:Saved8
        mov dx,word ptr cs:Saved9
        test ax,1
        je Branch18
        add ax,1
        adc dx,0
Branch18:
        stosw
        mov ax,dx
        stosw
        xor ax,ax
        stosw
        mov ax,bx
        stosw
        mov ax,cs
        stosw
        mov ax,word ptr cs:Saved3
        stosw
        xor ax,ax
        stosw
        stosw
        mov ah,0Bh
        push ds
        push cs
        pop ds
        call dword ptr cs:Saved13
        pop ds
        mov byte ptr cs:Saved12,1
Branch13:
        push cs
        pop ds
        cmp byte ptr ds:Saved34,1
        jne Branch19
        mov ah,40h
        mov bx,2
        mov cx,11h
        mov dx,offset Saved31
        int 21h                         ; DOS services
Branch19:
        mov ah,2Fh
        int 21h                         ; DOS services
        mov word ptr ds:Saved27,bx
        mov word ptr ds:Saved28,es
        mov ax,word ptr ds:Saved6
        mov es,ax
        dec ax
        mov ds,ax
        mov cx,word ptr ExecFlag
        mov word ptr cs:Saved22,cx
        mov ax,offset Saved29
        mov bx,cs
        cli
        mov ss,bx
        mov sp,ax
        sti
        mov bp,sp
        sub sp,0EEh
        mov ax,1305h
        mov cl,4
        shr ax,cl
        add bx,ax
        sub bx,word ptr cs:Saved6
        mov ah,4Ah
        int 21h                         ; DOS services
        jae Branch20
        jmp near ptr Branch21
Branch20:
        mov ax,word ptr es:[2Ch]
        mov word ptr [bp-0Eh],ax
        push ss
        pop es
        cld
        lds si,dword ptr cs:Saved18
        lea di,[bp-6Eh]
        lodsb
        cmp al,3Fh
        jb Branch22
        mov al,3Fh
Branch22:
        mov cl,al
        xor ch,ch
        rep movsb
        xor al,al
        stosb
        lds si,dword ptr cs:Saved20
        lea di,[bp-0EEh]
        lodsb
        cmp al,7Eh
        jb Branch23
        mov al,7Eh
Branch23:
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
        jb Branch24
        xor ax,ax
Branch24:
        mov word ptr cs:Saved7,ax
        mov ax,offset Saved29
        mov bx,cs
        cli
        mov ss,bx
        mov sp,ax
        sti
        mov es,word ptr cs:Saved6
        mov bx,word ptr cs:Saved22
        mov ah,4Ah
        int 21h                         ; DOS services
        jae Branch21
        mov ax,4C01h
        int 21h                         ; DOS services
Branch21:
        mov dx,word ptr cs:Saved27
        mov ds,word ptr cs:Saved28
        mov ah,1Ah
        int 21h                         ; DOS services
        push cs
        pop ds
        mov ax,251Bh
        mov dx,offset IgnoreInterrupt
        int 21h                         ; DOS services
        mov al,23h
        int 21h                         ; DOS services
        cmp byte ptr ds:Saved34,1
        jne Branch25
        xor bh,bh
        mov ah,3
        int 10h                         ; Video BIOS
        mov word ptr ds:Saved10,dx
        mov ah,40h
        mov bx,2
        mov cx,10h
        mov dx,offset Saved32
        int 21h                         ; DOS services
Branch25:
        mov ax,word ptr ds:Saved
        mov word ptr ds:Saved8,ax
        mov ax,word ptr ds:Saved2
        mov word ptr ds:Saved9,ax
        cmp byte ptr ds:Saved11,0
        je Branch26
        jmp short Branch27
        nop
Branch26:
        cmp byte ptr ds:Saved12,0
        je Branch28
        jmp near ptr Branch29
Branch28:
        push cs
        pop ds
        mov bx,word ptr cs:Saved5
        mov ax,4200h
        xor cx,cx
        xor dx,dx
        int 21h                         ; DOS services
        jae Branch30
        mov ax,4C01h
        int 21h                         ; DOS services
Branch30:
        mov cx,8000h
        cmp word ptr cs:Saved9,0
        jne Branch31
        cmp word ptr cs:Saved8,8000h
        jae Branch31
        mov cx,word ptr cs:Saved8
Branch31:
        sub word ptr cs:Saved8,cx
        sbb word ptr cs:Saved9,0
        mov dx,offset SetSwapMessages
        mov ah,3Fh
        int 21h                         ; DOS services
        jae Branch32
        mov ax,4C01h
        int 21h                         ; DOS services
Branch32:
        cmp ax,cx
        je Branch33
        mov ax,4C01h
        int 21h                         ; DOS services
Branch33:
        mov ax,ds
        add ax,800h
        mov ds,ax
        mov ax,word ptr cs:Saved8
        or ax,word ptr cs:Saved9
        jne Branch30
        jmp near ptr Branch7
Branch27:
        mov ds,word ptr cs:Saved4
        mov dx,word ptr cs:Saved3
        mov ax,cs
        mov es,ax
        xor bx,bx
Branch34:
        mov ax,4400h
        int 67h                         ; Expanded memory manager
        or ah,ah
        je Branch35
        mov ax,4C01h
        int 21h                         ; DOS services
Branch35:
        mov cx,4000h
        cmp word ptr cs:Saved9,0
        jne Branch36
        cmp word ptr cs:Saved8,4000h
        jae Branch36
        mov cx,word ptr cs:Saved8
Branch36:
        sub word ptr cs:Saved8,cx
        sbb word ptr cs:Saved9,0
        xor si,si
        mov di,offset SetSwapMessages
        cld
        shr cx,1
        jae Branch37
        movsb
Branch37:
        rep movsw
        inc bx
        mov ax,es
        add ax,400h
        mov es,ax
        mov ax,word ptr cs:Saved8
        or ax,word ptr cs:Saved9
        jne Branch34
        mov ah,48h
        int 67h                         ; Expanded memory manager
        jmp short Branch7
        nop
Branch29:
        mov ax,cs
        mov es,ax
        mov bx,offset SetSwapMessages
        mov di,offset Saved29
        mov si,di
        cld
        mov ax,word ptr cs:Saved8
        mov dx,word ptr cs:Saved9
        test ax,1
        je Branch38
        add ax,1
        adc dx,0
Branch38:
        stosw
        mov ax,dx
        stosw
        mov ax,word ptr cs:Saved3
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
        call dword ptr cs:Saved13
        pop ds
Branch7:
        push cs
        pop ds
        cmp byte ptr ds:Saved34,1
        jne Branch39
        mov ah,40h
        mov bx,2
        mov cx,10h
        mov dx,offset Saved33
        int 21h                         ; DOS services
        xor bh,bh
        mov ah,2
        mov dx,word ptr ds:Saved10
        int 10h                         ; Video BIOS
Branch39:
        cli
        mov ss,word ptr ds:Saved17
        mov sp,word ptr ds:Saved16
        sti
        mov ax,251Bh
        mov dx,word ptr cs:Saved23
        mov ds,word ptr cs:Saved24
        int 21h                         ; DOS services
        mov ax,2523h
        mov dx,word ptr cs:Saved25
        mov ds,word ptr cs:Saved26
        int 21h                         ; DOS services
        mov ds,word ptr cs:Saved15
        mov ax,word ptr cs:Saved7
        mov word ptr DosError,ax
        pop bp
        retf 8
        nop

; Set Swap Messages.
SetSwapMessages:
        mov bx,sp
        mov al,byte ptr ss:[bx+4]
        mov byte ptr cs:Saved34,al
        retf 2
Saved35   db 'EMMXXXX0',0

; Ems Installed.
EmsInstalled:
        mov ax,3567h
        int 21h                         ; DOS services
        mov ax,es
        or ax,bx
        jne Branch40
        cmp byte ptr es:[bx],0CFh
        jne Branch40
        xor al,al
        retf
Branch40:
        push ds
        push cs
        pop ds
        mov dx,offset Saved35
        mov ax,3D02h
        int 21h                         ; DOS services
        pop ds
        mov bx,ax
        mov al,0
        jb Branch41
        mov ax,4400h
        int 21h                         ; DOS services
        jb Branch42
        and dx,80h
        je Branch42
        mov ax,4407h
        int 21h                         ; DOS services
        jb Branch42
        or al,al
        je Branch42
        push bx
        mov ah,30h
        int 21h                         ; DOS services
        pop bx
        xchg ah,al
        cmp ax,30Ah
        jb Branch43
        mov ax,440Ah
        int 21h                         ; DOS services
        jb Branch43
        and dx,8000h
        jne Branch42
Branch43:
        mov al,1
        jmp short Branch44
Branch42:
        xor al,al
Branch44:
        push ax
        mov ah,3Eh
        int 21h                         ; DOS services
        pop ax
Branch41:
        retf

; Linear Address.
LinearAddress:
        mov bx,sp
        mov ax,word ptr ss:[bx+4]
        xor dx,dx
        mov cx,4
Branch45:
        shl ax,1
        rcl dx,1
        loop Branch45
        add ax,word ptr ss:[bx+2]
        adc dx,0
        push dx
        push ax
        mov ax,word ptr ss:[bx+8]
        xor dx,dx
        mov cx,4
Branch46:
        shl ax,1
        rcl dx,1
        loop Branch46
        add ax,word ptr ss:[bx+6]
        adc dx,0
        pop bx
        pop cx
        sub ax,bx
        sbb dx,cx
        retn 8

; Obtain the segment of the EMS page frame.
EmsPageFrame:
        mov ah,41h
        int 67h                         ; Expanded memory manager
        or ah,ah
        mov ax,bx
        je Branch47
        xor ax,ax
Branch47:
        retf

; Alloc Ems Pages.
AllocEmsPages:
        mov bx,sp
        mov bx,word ptr ss:[bx+4]
        mov ah,43h
        int 67h                         ; Expanded memory manager
        or ah,ah
        mov ax,dx
        je Branch48
        mov ax,0FFFFh
Branch48:
        retf 2

; Release the EMS handle in DX.
FreeEmsPages:
        mov bx,sp
        mov dx,word ptr ss:[bx+4]
        mov ah,45h
        int 67h                         ; Expanded memory manager
        retf 2
code    ends
        end
