; Service the serial ports on a shared interrupt.
LOCALS
DATA       SEGMENT WORD PUBLIC
           EXTRN   DefLong:BYTE
           EXTRN   DefLong2:BYTE
           EXTRN   DefLong3:BYTE
           EXTRN   DefBuf2:BYTE
DATA       ENDS
CODE       SEGMENT BYTE PUBLIC
           ASSUME  CS:CODE,DS:DATA
           PUBLIC  UartIntOne
           PUBLIC  UartIntTwo
           PUBLIC  UartIntThree
           PUBLIC  UartIntFour
           PUBLIC  RunApUart
           PUBLIC  ProcessApUart


; Uart Int One.
UartIntOne:
           push    ax
           push    bx
           push    cx
           push    dx
           push    ds
           push    es
           push    di
           mov     ax,SEG DATA
           mov     ds,ax
           lds     bx,dword ptr DefLong
           jmp     short Branch

; Uart Int Two.
UartIntTwo:
           push    ax
           push    bx
           push    cx
           push    dx
           push    ds
           push    es
           push    di
           mov     ax,SEG DATA
           mov     ds,ax
           lds     bx,dword ptr DefLong2
           jmp     short Branch

; Uart Int Three.
UartIntThree:
           push    ax
           push    bx
           push    cx
           push    dx
           push    ds
           push    es
           push    di
           mov     ax,SEG DATA
           mov     ds,ax
           lds     bx,dword ptr DefLong3
           jmp     short Branch

; Uart Int Four.
UartIntFour:
           push    ax
           push    bx
           push    cx
           push    dx
           push    ds
           push    es
           push    di
           mov     ax,SEG DATA
           mov     ds,ax
           lds     bx,dword ptr DefBuf2
           jmp     short Branch
Branch:
           mov     dx,word ptr [bx]
           mov     cx,dx
           cld
           add     dx,2
           in      al,dx
           shr     ax,1
           jb      Branch2
Branch3:
           rcl     ax,1
           push    ax
           and     ax,6
           mov     di,ax
           jmp     word ptr cs:Saved[di]
Saved      dw offset Branch4
           dw offset Branch5
           dw offset Branch6
           dw offset Branch7
Branch2:
           jmp     Branch8
Branch7:
           mov     dx,cx
           add     dx,5
           in      al,dx
           or      byte ptr [bx+82],al
           test    al,10h
           je      Branch9
           mov     byte ptr [bx+89],1
Branch9:
           jmp     Branch10
Branch6:
           mov     dx,cx
           in      al,dx
           mov     byte ptr [bx+99],al
           test    byte ptr [bx+84],2
           je      Branch11
           cmp     al,byte ptr [bx+88]
           jne     Branch12
           mov     byte ptr [bx+85],1
           jmp     Branch13
Branch12:
           cmp     al,byte ptr [bx+87]
           jne     Branch11
           mov     byte ptr [bx+85],0
           cmp     word ptr [bx+10],0
           je      Branch13
           push    ds
           push    bx
           call    RunApUart
           jmp     short Branch13
Branch11:
           test    byte ptr [bx+84],1
           je      Branch14
           mov     ax,word ptr [bx+6]
           cmp     ax,word ptr [bx+14]
           jl      Branch14
           cmp     byte ptr [bx+86],0
           jne     Branch14
           mov     byte ptr [bx+86],1
           mov     ah,byte ptr [bx+88]
           mov     di,ds
           mov     es,di
           call    Branch15
Branch14:
           test    byte ptr [bx+104],3
           je      Branch16
           mov     ax,word ptr [bx+6]
           cmp     ax,word ptr [bx+18]
           jb      Branch16
           test    byte ptr [bx+105],1
           jne     Branch16
           mov     al,byte ptr [bx+104]
           xor     byte ptr [bx+81],al
           mov     byte ptr [bx+105],1
           mov     al,byte ptr [bx+81]
           mov     dx,cx
           add     dx,4
           out     dx,al
Branch16:
           mov     ax,word ptr [bx+4]
           cmp     ax,word ptr [bx+6]
           jbe     Branch17
           mov     al,byte ptr [bx+99]
           les     di,dword ptr [bx+30]
           stosb
           inc     word ptr [bx+6]
           mov     word ptr [bx+30],di
           cmp     di,word ptr [bx+38]
           jb      Branch13
           mov     ax,word ptr [bx+26]
           mov     word ptr [bx+30],ax
Branch13:
           pop     ax
           test    ax,0C0h
           je      Branch18
           push    ax
           mov     dx,cx
           add     dx,5
           in      al,dx
           or      byte ptr [bx+82],al
           test    ax,1
           je      Branch19
           jmp     Branch6
Branch19:
           jmp     short Branch10
Branch17:
           inc     word ptr [bx+12]
           jmp     short Branch10
Branch5:
           mov     byte ptr [bx+90],1
           mov     dx,cx
           add     dx,5
           in      al,dx
           or      byte ptr [bx+82],al
           cmp     word ptr [bx+10],0
           je      Branch20
           test    byte ptr [bx+100],3
           jne     Branch20
           push    ds
           push    bx
           call    RunApUart
           jmp     short Branch10
Branch20:
           sub     dx,4
           mov     al,0Dh
           out     dx,al
           mov     byte ptr [bx+92],0
           jmp     short Branch10
Branch4:
           mov     dx,cx
           add     dx,6
           in      al,dx
           mov     ah,byte ptr [bx+80]
           and     ah,0Bh
           or      al,ah
           mov     byte ptr [bx+80],al
           cmp     word ptr [bx+10],0
           je      Branch10
           push    ds
           push    bx
           call    RunApUart
Branch10:
           pop     ax
Branch18:
           mov     dx,cx
           add     dx,2
           in      al,dx
           shr     ax,1
           jb      Branch8
           jmp     Branch3
Branch8:
           mov     al,20h
           test    word ptr [bx+2],1000h
           je      Branch21
           out     0A0h,al
Branch21:
           out     20h,al
           cmp     byte ptr [bx+95],1
           je      Branch22
           mov     dx,cx
           inc     dx
           in      al,dx
           mov     ah,al
           xor     al,al
           out     dx,al
           mov     al,ah
           out     dx,al
Branch22:
           pop     di
           pop     es
           pop     ds
           pop     dx
           pop     cx
           pop     bx
           pop     ax
           iret

; Run Ap Uart.
RunApUart:
           push    bp
           mov     bp,sp
           push    ds
           mov     ds,word ptr [bp+6]
           mov     bx,word ptr [bp+4]
           mov     ah,byte ptr [bx+80]
           xor     ah,byte ptr [bx+101]
           mov     al,byte ptr [bx+102]
           and     al,ah
           je      Branch23
           mov     byte ptr [bx+100],1
           jmp     short Branch24
Branch23:
           test    byte ptr [bx+84],2
           je      Branch25
           cmp     byte ptr [bx+85],1
           mov     byte ptr [bx+100],2
           je      Branch24
Branch25:
           mov     dx,word ptr [bx]
           inc     dx
           mov     al,0Fh
           out     dx,al
           mov     byte ptr [bx+92],1
           les     di,dword ptr [bx+50]
           mov     ah,byte ptr es:[di]
           call    Branch15
           mov     byte ptr [bx+100],0
           dec     word ptr [bx+10]
           inc     word ptr [bx+50]
           mov     ax,word ptr [bx+50]
           cmp     ax,word ptr [bx+54]
           jne     Branch24
           mov     ax,word ptr [bx+42]
           mov     word ptr [bx+50],ax
Branch24:
           pop     ds
           pop     bp
           ret     4
Branch15:
           cmp     byte ptr [bx+92],1
           jne     Branch26
           mov     byte ptr [bx+90],0
Branch26:
           mov     dx,word ptr [bx]
           add     dx,5
Branch27:
           in      al,dx
           test    al,20h
           je      Branch27
           mov     al,ah
           mov     dx,word ptr [bx]
           out     dx,al
           ret

; Process Ap Uart.
ProcessApUart:
           push    bp
           mov     bp,sp
           push    ds
           mov     ds,word ptr [bp+8]
           mov     bx,word ptr [bp+6]
           mov     ah,byte ptr [bp+4]
           call    Branch15
           pop     ds
           pop     bp
           ret     6
CODE       ENDS
           END
