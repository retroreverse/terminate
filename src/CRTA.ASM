; Text mode display, console and keyboard.
LOCALS
DATA       SEGMENT WORD PUBLIC
           EXTRN   DefFlag:BYTE
           EXTRN   DefFlag2:BYTE
           EXTRN   DefFlag3:BYTE
           EXTRN   SetuFlag4:BYTE
           EXTRN   DefFlag4:BYTE
           EXTRN   DefFlag5:BYTE
           EXTRN   DefNum2:BYTE
           EXTRN   DefNum3:BYTE
           EXTRN   TimeNum:BYTE
           EXTRN   MainFlag17:BYTE
           EXTRN   OpCrFlag2:BYTE
           EXTRN   InfoFlag171:BYTE
           EXTRN   SetuFlag32:BYTE
           EXTRN   MainFlag18:BYTE
           EXTRN   StarFlag25:BYTE
           EXTRN   Flag:BYTE
           EXTRN   WindFlag21:BYTE
           EXTRN   WindFlag22:BYTE
           EXTRN   OpCrFlag3:BYTE
           EXTRN   Flag2:BYTE
           EXTRN   Flag3:BYTE
           EXTRN   MousNum3:BYTE
           EXTRN   MousNum4:BYTE
           EXTRN   OpCrFlag4:BYTE
           EXTRN   Flag4:BYTE
           EXTRN   OpCrFlag5:BYTE
           EXTRN   Flag5:BYTE
           EXTRN   Flag6:BYTE
           EXTRN   Num:BYTE
           EXTRN   Num2:BYTE
           EXTRN   Flag7:BYTE
           EXTRN   Num3:BYTE
           EXTRN   Buf:BYTE
           EXTRN   Num4:BYTE
           EXTRN   Num5:BYTE
           EXTRN   Num6:BYTE
           EXTRN   OpCrFlag7:BYTE
           EXTRN   Flag8:BYTE
DATA       ENDS
CODE       SEGMENT BYTE PUBLIC
           ASSUME  CS:CODE,DS:DATA
           EXTRN   GetAdapterType:NEAR
           EXTRN   FlushScreen:NEAR
           PUBLIC  KeyReady
           PUBLIC  ReadKeyWord
           PUBLIC  ReadKeyChar
           PUBLIC  GetCursorShape
           PUBLIC  BiosCursor
           PUBLIC  ScrollDown
           PUBLIC  SetDeviceHandlers
           PUBLIC  AssignConsole
           PUBLIC  InitVideo
           PUBLIC  ResetConsole
           PUBLIC  LowVideo
           PUBLIC  HighVideo
           PUBLIC  NormalVideo
           PUBLIC  TextForeground
           PUBLIC  TextBackground
           PUBLIC  MoveCursor
           PUBLIC  MoveScreenCursor
           PUBLIC  CursorCol
           PUBLIC  CursorRow
           PUBLIC  GetTextMode
           PUBLIC  GetVideoMode
           PUBLIC  SetTextMode
           PUBLIC  SetWindow
           PUBLIC  ClearWindow
           PUBLIC  WaitMillis
           PUBLIC  SetCursorShape
           PUBLIC  CursorShape
           PUBLIC  CursorTop
           PUBLIC  CursorBottom
           PUBLIC  ScreenCol
           PUBLIC  ScreenRow
           PUBLIC  ScreenPosition
           PUBLIC  ShiftState
           PUBLIC  PeekKey
           PUBLIC  StartTone
           PUBLIC  StopTone
           PUBLIC  SelectPage
           PUBLIC  ClearToEol
           PUBLIC  GetLineBounds
           PUBLIC  InsertScreenLine
           PUBLIC  DeleteScreenLine
           PUBLIC  GetScrollBounds
           PUBLIC  ScrollRectUp
           PUBLIC  ScrollRectDown
           PUBLIC  ReadScreenCell
           PUBLIC  ReadScreenAttr

Saved      dw SEG DATA
Saved2      db 0FFh,0,1,0FFh,3,3,5,4,4,0FFh,2,2,2
Saved3      db 0,0,0,0,3,3,5,4,4,0,2,2,2
Branch:
           mov     word ptr MousNum4,19h
           mov     word ptr Num6,19h
           mov     word ptr Buf,18h
           and     word ptr OpCrFlag3,0FFh
           mov     al,byte ptr DefFlag3
           cmp     al,0FFh
           je      Branch2
           cmp     al,4
           ja      Branch2
           mov     byte ptr OpCrFlag4,al
           mov     byte ptr Flag4,al
           cmp     al,2
           jae     Branch3
           mov     byte ptr Flag4,0
           mov     byte ptr OpCrFlag4,1
           cmp     byte ptr OpCrFlag3,7
           jne     Branch4
           mov     byte ptr OpCrFlag4,0
Branch4:
           ret
Branch3:
           jmp     short Branch5
Branch2:
           mov     ax,1A00h
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           cmp     al,1Ah
           jne     Branch6
           mov     dx,bx
           cmp     dl,0Ch
           ja      Branch6
           mov     al,dl
           mov     bx,offset Saved2
           xlat    byte ptr cs:[bx]
           cmp     al,0FFh
           je      Branch6
           mov     byte ptr OpCrFlag4,al
           mov     al,dl
           or      dh,dh
           je      Branch7
           cmp     dh,0Ch
           ja      Branch7
           cmp     dh,dl
           jb      Branch7
           mov     al,dh
Branch7:
           mov     bx,offset Saved3
           xlat    byte ptr cs:[bx]
           mov     byte ptr Flag4,al
           jmp     short Branch5
Branch6:
           mov     byte ptr OpCrFlag4,3
           mov     byte ptr Flag4,3
           mov     bx,0FF10h
           mov     cx,0FFFFh
           mov     ax,1200h
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           xor     al,al
           cmp     cx,0FFFFh
           je      Branch8
           cmp     bh,1
           ja      Branch8
           cmp     bh,1
           je      Branch9
           cmp     byte ptr OpCrFlag3,7
           je      Branch10
           jmp     short Branch5
Branch9:
           cmp     byte ptr OpCrFlag3,7
           jne     Branch10
Branch5:
           mov     cx,word ptr TimeNum
           mov     es,cx
           mov     cl,byte ptr es:[84h]
           mov     byte ptr Buf,cl
           inc     cl
           mov     byte ptr MousNum4,cl
           mov     byte ptr Num6,cl
           cmp     byte ptr MousNum3,50h
           ja      Branch11
           cmp     cl,19h
           je      Branch11
           cmp     cl,2Bh
           jne     Branch12
           cmp     byte ptr OpCrFlag4,3
           je      Branch13
Branch12:
           cmp     cl,32h
           jne     Branch11
           cmp     byte ptr OpCrFlag4,4
           jne     Branch11
Branch13:
           or      word ptr OpCrFlag3,100h
Branch11:
           ret
Branch8:
           mov     byte ptr Flag4,0
Branch10:
           cmp     byte ptr OpCrFlag4,3
           jne     Branch11
           mov     byte ptr OpCrFlag4,1
           cmp     byte ptr OpCrFlag3,7
           jne     Branch11
           mov     byte ptr OpCrFlag4,0
           ret

; Check the keyboard buffer without removing a key.
KeyReady:
           cmp     byte ptr Flag8,0
           ja      Branch14
           cmp     byte ptr SetuFlag4,1
           jne     Branch15
           mov     ah,11h
           int     16h                  ; Keyboard BIOS
           jmp     short Branch16
Branch15:
           mov     ah,1
           int     16h                  ; Keyboard BIOS
Branch16:
           mov     al,0
           je      Branch17
Branch14:
           mov     al,1
Branch17:
           retf

; Wait for a key and return its scan and character codes.
ReadKeyWord:
           int     28h                  ; DOS idle
           push    cs
           call    KeyReady
           or      al,al
           je      ReadKeyWord
           cmp     byte ptr SetuFlag4,1
           jne     Branch18
           mov     ah,10h
           int     16h                  ; Keyboard BIOS
           cmp     al,0E0h
           jne     Branch19
           cmp     ah,0
           je      Branch19
           xor     al,al
Branch19:
           retf
Branch18:
           mov     ah,0
           int     16h                  ; Keyboard BIOS
           retf
Branch20:
           cmp     byte ptr Flag2,0
           je      Branch21
           mov     byte ptr Flag2,0
Branch22:
           push    cs
           call    KeyReady
           or      al,al
           je      Branch23
           push    cs
           call    ReadKeyWord
           jmp     short Branch22
Branch23:
           mov     al,5Eh
           call    Branch24
           mov     al,43h
           call    Branch24
           mov     al,0Dh
           call    Branch24
           mov     al,0Ah
           call    Branch24
           int     23h
Branch21:
           ret

; Read Key Char.
ReadKeyChar:
           mov     al,byte ptr Flag8
           mov     byte ptr Flag8,0
           or      al,al
           jne     Branch25
           push    cs
           call    ReadKeyWord
           or      al,al
           jne     Branch25
           mov     byte ptr Flag8,ah
           or      ah,ah
           jne     Branch25
           mov     al,3
Branch25:
           call    Branch20
           retf
Branch26:
           cmp     byte ptr InfoFlag171,0
           je      Branch27
           cmp     byte ptr Flag7,1
           je      Branch27
           mov     bx,word ptr TimeNum
           mov     es,bx
           xor     bx,bx
           mov     bl,byte ptr Flag3
           shl     bx,1
           mov     word ptr es:[bx+80],dx
           xor     ah,ah
           mov     al,dh
           mul     byte ptr MousNum3
           xor     dh,dh
           add     ax,dx
           shl     ax,1
           add     ax,word ptr es:[4Eh]
           shr     ax,1
           mov     bx,ax
           mov     dx,word ptr es:[63h]
           mov     al,0Eh
           out     dx,al
           jmp     short Branch28
Branch28:
           mov     al,bh
           inc     dx
           out     dx,al
           jmp     short Branch29
Branch29:
           dec     dx
           mov     al,0Fh
           out     dx,al
           jmp     short Branch30
Branch30:
           mov     al,bl
           inc     dx
           out     dx,al
           jmp     short Branch31
Branch31:
           ret
Branch27:
           mov     bh,byte ptr Flag3
           mov     ah,2
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           ret
Branch32:
           cmp     byte ptr InfoFlag171,0
           je      Branch33
           cmp     byte ptr Flag7,1
           je      Branch33
           mov     bx,word ptr TimeNum
           mov     es,bx
           xor     bx,bx
           mov     bl,byte ptr Flag3
           shl     bx,1
           mov     dx,word ptr es:[bx+80]
           mov     cx,word ptr es:[60h]
           ret
Branch33:
           mov     bh,byte ptr Flag3
           mov     ah,3
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           ret

; Get Cursor Shape.
GetCursorShape:
           call    Branch32
           mov     ax,cx
           ret
Branch34:
           mov     bx,4
Branch35:
           dec     bx
           jne     Branch35
           cmp     al,byte ptr es:[di]
           loope   Branch34
           ret

; Bios Cursor.
BiosCursor:
           push    ds
           push    ax
           mov     ds,word ptr cs:Saved
           mov     al,byte ptr MainFlag17
           mov     byte ptr Flag2,al
           pop     ax
           pop     ds
           iret
Branch36:
           mov     bh,byte ptr Flag3
           mov     ah,8
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           ret
Branch37:
           call    Branch36
           and     ah,7Fh
           mov     byte ptr MainFlag18,ah
           mov     byte ptr Flag6,ah
           ret
Branch38:
           mov     ah,0Fh
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           and     al,7Fh
           mov     byte ptr OpCrFlag3,al
           mov     byte ptr MousNum3,ah
           mov     byte ptr Num5,ah
           mov     byte ptr Flag3,bh
           mov     byte ptr Flag5,1
           cmp     byte ptr DefFlag5,0
           je      Branch39
           mov     byte ptr DefFlag,0
Branch39:
           xor     dx,dx
           mov     cx,word ptr DefNum3
           cmp     al,7
           je      Branch40
           mov     cx,word ptr TimeNum
           mov     es,cx
           mov     cx,word ptr es:[4Eh]
           shr     cx,1
           shr     cx,1
           shr     cx,1
           shr     cx,1
           add     cx,0B800h
           cmp     byte ptr DefFlag5,0
           je      Branch41
           mov     dx,cx
           xor     cx,cx
           shl     dx,1
           rcl     cx,1
           shl     dx,1
           rcl     cx,1
           shl     dx,1
           rcl     cx,1
           shl     dx,1
           rcl     cx,1
           push    ax
           mov     ax,7
           mov     bx,word ptr DefNum2
           int     31h
           pop     ax
           mov     cx,word ptr DefNum2
Branch41:
           cmp     al,3
           jbe     Branch40
           mov     byte ptr Flag5,0
Branch40:
           mov     word ptr Num,cx
           mov     word ptr Num4,cx
           cmp     byte ptr DefFlag,1
           je      Branch42
           mov     byte ptr Flag7,0
           ret
Branch42:
           mov     es,cx
           xor     di,di
           mov     ax,0FE00h
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           xor     al,al
           mov     bx,es
           cmp     bx,word ptr Num
           je      Branch43
           mov     word ptr Num,bx
           mov     word ptr Num4,bx
           inc     al
Branch43:
           mov     byte ptr Flag7,al
           mov     al,byte ptr OpCrFlag3
           ret
Branch44:
           mov     byte ptr StarFlag25,dl
           mov     byte ptr WindFlag21,dh
           mov     byte ptr Flag,cl
           mov     byte ptr WindFlag22,ch
           ret
Branch45:
           xor     dl,dl
           mov     cl,dl
           mov     dh,byte ptr MousNum3
           dec     dh
           mov     ch,byte ptr Buf
           call    Branch44
           ret
Branch46:
           cmp     byte ptr DefFlag2,0
           je      Branch47
           cmp     byte ptr DefFlag4,20h
           jne     Branch47
           mov     ah,6
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           ret
Branch47:
           cld
           push    ds
           push    bp
           mov     bp,sp
           sub     sp,5
           push    es
           push    ds
           push    dx
           mov     dx,word ptr Num
           mov     es,dx
           mov     ds,dx
           pop     dx
           pop     ds
           pop     es
           mov     byte ptr [bp-4],bh
           mov     ah,byte ptr DefFlag4
           mov     byte ptr [bp-5],ah
           mov     byte ptr DefFlag4,20h
           mov     ah,dh
           sub     ah,ch
           inc     ah
           cmp     al,ah
           jbe     Branch48
           mov     al,ah
           jmp     short Branch49
Branch48:
           or      al,al
           jne     Branch49
           mov     al,ah
Branch49:
           mov     byte ptr [bp-3],al
           sub     ah,al
           mov     byte ptr [bp-2],ah
           xor     ah,ah
           mov     al,dl
           sub     al,cl
           inc     al
           mov     byte ptr [bp-1],al
           mov     si,ax
           mov     bx,word ptr MousNum3
           mov     al,ch
           mul     bx
           xor     ch,ch
           add     ax,cx
           shl     ax,1
           mov     di,ax
           shl     si,1
           shl     bx,1
           mov     cx,bx
           sub     bx,si
           xor     ah,ah
           mov     al,byte ptr [bp-3]
           mul     cx
           mov     si,di
           add     si,ax
           mov     al,byte ptr SetuFlag32
           mov     dx,word ptr Num
           mov     es,dx
           mov     ds,dx
           xor     ch,ch
           shr     al,1
           jae     Branch50
           cmp     dh,0B8h
           jne     Branch50
           mov     dx,3DAh
           cmp     byte ptr [bp-2],0
           je      Branch51
Branch52:
           mov     cl,byte ptr [bp-1]
Branch53:
           cli
Branch54:
           in      al,dx
           shr     al,1
           jb      Branch54
Branch55:
           in      al,dx
           shr     al,1
           jae     Branch55
           movsw
           sti
           loop    Branch53
           add     di,bx
           add     si,bx
           dec     byte ptr [bp-2]
           jne     Branch52
Branch51:
           mov     si,bx
           mov     bh,byte ptr [bp-4]
           mov     bl,byte ptr [bp-5]
Branch56:
           mov     cl,byte ptr [bp-1]
Branch57:
           cli
Branch58:
           in      al,dx
           test    al,8
           jne     Branch59
           shr     al,1
           jb      Branch58
Branch60:
           in      al,dx
           shr     al,1
           jae     Branch60
Branch59:
           xchg    bx,ax
           stosw
           sti
           xchg    bx,ax
           loop    Branch57
           add     di,si
           dec     byte ptr [bp-3]
           jne     Branch56
           jmp     short Branch61
Branch50:
           mov     dl,byte ptr [bp-1]
           mov     dh,byte ptr [bp-2]
           mov     ah,byte ptr [bp-4]
           mov     al,byte ptr [bp-5]
           or      dh,dh
           je      Branch62
Branch63:
           mov     cl,dl
           rep movsw
           add     di,bx
           add     si,bx
           dec     dh
           jne     Branch63
Branch62:
           mov     dh,byte ptr [bp-3]
Branch64:
           mov     cl,dl
           rep stosw
           add     di,bx
           dec     dh
           jne     Branch64
Branch61:
           mov     sp,bp
           pop     bp
           pop     ds
           ret

; Scroll Down.
ScrollDown:
           cmp     byte ptr DefFlag2,0
           je      Branch65
           cmp     byte ptr DefFlag4,20h
           jne     Branch65
           mov     ah,7
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           ret
Branch65:
           cld
           push    ds
           push    bp
           mov     bp,sp
           sub     sp,5
           mov     byte ptr [bp-4],bh
           mov     ah,byte ptr DefFlag4
           mov     byte ptr [bp-5],ah
           mov     byte ptr DefFlag4,20h
           mov     bl,dh
           sub     bl,ch
           inc     bl
           cmp     al,bl
           jbe     Branch66
           mov     al,bl
           jmp     short Branch67
Branch66:
           or      al,al
           jne     Branch67
           mov     al,bl
Branch67:
           mov     byte ptr [bp-3],al
           sub     bl,al
           mov     byte ptr [bp-2],bl
           xor     ah,ah
           mov     al,dl
           sub     al,cl
           inc     al
           mov     byte ptr [bp-1],al
           mov     si,ax
           mov     al,dh
           mov     bx,word ptr MousNum3
           mul     bx
           xor     ch,ch
           add     ax,cx
           shl     ax,1
           mov     di,ax
           shl     si,1
           shl     bx,1
           mov     cx,bx
           add     bx,si
           xor     ah,ah
           mov     al,byte ptr [bp-3]
           mul     cx
           mov     si,di
           sub     si,ax
           mov     al,byte ptr SetuFlag32
           mov     dx,word ptr Num
           mov     es,dx
           mov     ds,dx
           xor     ch,ch
           shr     al,1
           jae     Branch68
           cmp     dh,0B8h
           jne     Branch68
           mov     dx,3DAh
           cmp     byte ptr [bp-2],0
           je      Branch69
Branch70:
           mov     cl,byte ptr [bp-1]
Branch71:
           cli
Branch72:
           in      al,dx
           shr     al,1
           jb      Branch72
Branch73:
           in      al,dx
           shr     al,1
           jae     Branch73
           movsw
           sti
           loop    Branch71
           sub     di,bx
           sub     si,bx
           dec     byte ptr [bp-2]
           jne     Branch70
Branch69:
           mov     si,bx
           mov     bh,byte ptr [bp-4]
           mov     bl,byte ptr [bp-5]
Branch74:
           mov     cl,byte ptr [bp-1]
Branch75:
           cli
Branch76:
           in      al,dx
           test    al,8
           jne     Branch77
           shr     al,1
           jb      Branch76
Branch78:
           in      al,dx
           shr     al,1
           jae     Branch78
Branch77:
           mov     ax,bx
           stosw
           sti
           loop    Branch75
           sub     di,si
           dec     byte ptr [bp-3]
           jne     Branch74
           jmp     short Branch79
Branch68:
           mov     dl,byte ptr [bp-1]
           mov     dh,byte ptr [bp-2]
           mov     ah,byte ptr [bp-4]
           mov     al,byte ptr [bp-5]
           or      dh,dh
           je      Branch80
Branch81:
           mov     cl,dl
           rep movsw
           sub     di,bx
           sub     si,bx
           dec     dh
           jne     Branch81
Branch80:
           mov     dh,byte ptr [bp-3]
Branch82:
           mov     cl,dl
           rep stosw
           sub     di,bx
           dec     dh
           jne     Branch82
Branch79:
           mov     sp,bp
           pop     bp
           pop     ds
           ret
Branch83:
           xor     ax,ax
           retf    4
Branch84:
           push    di
           mov     cl,al
           mov     ch,byte ptr MainFlag18
           cmp     byte ptr InfoFlag171,1
           jne     Branch85
           cmp     byte ptr Flag5,1
           jne     Branch85
           cmp     byte ptr Flag7,1
           jne     Branch86
           push    cx
           mov     bh,byte ptr Flag3
           mov     ah,3
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           pop     cx
           jmp     short Branch87
Branch86:
           mov     bx,word ptr TimeNum
           mov     es,bx
           xor     bx,bx
           mov     bl,byte ptr Flag3
           shl     bx,1
           mov     dx,word ptr es:[bx+80]
Branch87:
           mov     al,dh
           xor     dh,dh
           mul     byte ptr MousNum3
           mov     di,ax
           add     di,dx
           shl     di,1
           mov     es,word ptr Num
           cmp     byte ptr SetuFlag32,0
           je      Branch88
           mov     dx,3DAh
           cli
Branch89:
           in      al,dx
           test    al,8
           jne     Branch88
           shr     al,1
           jb      Branch89
Branch90:
           in      al,dx
           shr     al,1
           jae     Branch90
Branch88:
           xchg    cx,ax
           stosw
           sti
           xchg    cx,ax
           jmp     short Branch91
Branch85:
           mov     al,cl
           mov     bl,ch
           mov     bh,byte ptr Flag3
           mov     cx,1
           mov     ah,9
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
Branch91:
           pop     di
           ret
Branch92:
           inc     dh
           cmp     dh,byte ptr WindFlag22
           jbe     Branch93
           dec     dh
           push    bx
           push    cx
           push    di
           push    si
           push    es
           push    dx
           mov     bh,byte ptr MainFlag18
           mov     cx,word ptr StarFlag25
           mov     dx,word ptr WindFlag21
           mov     al,1
           call    Branch46
           pop     dx
           pop     es
           pop     si
           pop     di
           pop     cx
           pop     bx
Branch93:
           ret
Branch24:
           push    di
           push    si
           push    bx
           push    cx
           push    dx
           push    es
           push    ax
           call    Branch32
           pop     ax
           cmp     al,0Dh
           je      Branch94
           cmp     al,0Ah
           je      Branch95
           cmp     al,8
           je      Branch96
           cmp     al,7
           je      Branch97
           push    dx
           call    Branch84
           pop     dx
           inc     dl
           cmp     dl,byte ptr WindFlag21
           jbe     Branch98
           mov     dl,byte ptr StarFlag25
           jmp     short Branch95
Branch97:
           mov     ah,0Eh
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           jmp     short Branch99
Branch96:
           cmp     dl,byte ptr StarFlag25
           je      Branch99
           dec     dl
           jmp     short Branch98
Branch94:
           mov     dl,byte ptr StarFlag25
           jmp     short Branch98
Branch95:
           call    Branch92
Branch98:
           call    Branch26
Branch99:
           pop     es
           pop     dx
           pop     cx
           pop     bx
           pop     si
           pop     di
           ret
Branch100:
           push    cx
           mov     cx,di
           sub     cx,si
           jcxz    Branch101
           push    dx
           push    di
           push    ds
           push    es
           mov     al,bh
           xor     bh,bh
           mul     byte ptr MousNum3
           mov     di,ax
           add     di,bx
           shl     di,1
           mov     ah,byte ptr MainFlag18
           mov     al,byte ptr SetuFlag32
           mov     bx,word ptr Num
           push    es
           pop     ds
           mov     es,bx
           cld
           or      al,al
           je      Branch102
           mov     dx,3DAh
Branch103:
           lodsb
           mov     bx,ax
           cli
Branch104:
           in      al,dx
           test    al,8
           jne     Branch105
           shr     al,1
           jb      Branch104
Branch106:
           in      al,dx
           shr     al,1
           jae     Branch106
Branch105:
           xchg    bx,ax
           stosw
           sti
           xchg    bx,ax
           loop    Branch103
           jmp     short Branch107
Branch102:
           lodsb
           stosw
           loop    Branch102
Branch107:
           pop     es
           pop     ds
           pop     di
           pop     dx
Branch101:
           pop     cx
           ret
Branch108:
           push    es
           push    di
           push    cx
           call    Branch32
           pop     cx
           pop     di
           pop     es
           mov     bx,dx
           mov     si,di
Branch109:
           mov     al,byte ptr es:[di]
           cmp     al,0Dh
           ja      Branch110
           je      Branch111
           cmp     al,0Ah
           je      Branch112
           cmp     al,8
           je      Branch113
           cmp     al,7
           je      Branch114
Branch110:
           inc     di
           inc     dl
           cmp     dl,byte ptr WindFlag21
           jbe     Branch115
           call    Branch100
           call    Branch92
           mov     dl,byte ptr StarFlag25
           jmp     short Branch116
Branch114:
           call    Branch100
           mov     al,7
           call    Branch24
           jmp     short Branch117
Branch113:
           call    Branch100
           cmp     dl,byte ptr StarFlag25
           je      Branch117
           dec     dl
           jmp     short Branch117
Branch112:
           call    Branch100
           call    Branch92
           jmp     short Branch117
Branch111:
           call    Branch100
           mov     dl,byte ptr StarFlag25
Branch117:
           inc     di
Branch116:
           mov     si,di
           mov     bx,dx
Branch115:
           loop    Branch109
           call    Branch100
           call    Branch26
           ret
Branch118:
           mov     bx,sp
           les     di,dword ptr ss:[bx+4]
           mov     cx,word ptr es:[di+8]
           jcxz    Branch119
           sub     word ptr es:[di+8],cx
           les     di,dword ptr es:[di+12]
           mov     byte ptr DefFlag4,20h
           cmp     byte ptr InfoFlag171,1
           jne     Branch120
           cmp     byte ptr Flag5,1
           jne     Branch120
           call    Branch108
           jmp     short Branch119
Branch120:
           mov     al,byte ptr es:[di]
           call    Branch24
           inc     di
           loop    Branch120
Branch119:
           call    Branch20
           xor     ax,ax
           retf    4
Branch121:
           push    bp
           mov     bp,sp
           les     di,dword ptr [bp+6]
           mov     si,word ptr es:[di+8]
           mov     cx,word ptr es:[di+4]
           dec     cx
           dec     cx
           push    cx
           xor     bx,bx
           les     di,dword ptr es:[di+12]
           mov     ax,word ptr Num2
           or      ax,ax
           je      Branch122
           cmp     ax,cx
           jbe     Branch123
Branch122:
           mov     word ptr Num2,cx
Branch123:
           mov     byte ptr Flag8,0
           push    cs
           call    ReadKeyChar
           mov     cx,1
           cmp     al,8
           je      Branch124
           cmp     al,13h
           je      Branch124
           cmp     al,4
           je      Branch125
           dec     cx
           cmp     al,1Bh
           je      Branch124
           cmp     al,7Fh
           je      Branch124
           cmp     al,1
           je      Branch124
           cmp     al,6
           je      Branch125
           cmp     al,1Ah
           je      Branch126
           cmp     al,0Dh
           je      Branch127
           cmp     al,20h
           jb      Branch123
           cmp     bx,word ptr Num2
           je      Branch123
           mov     byte ptr es:[bx+di],al
           call    Branch24
           inc     bx
           cmp     bx,si
           jbe     Branch123
           mov     si,bx
           jmp     short Branch123
Branch128:
           les     di,dword ptr [bp+6]
           pop     cx
           mov     word ptr Num2,cx
           xor     ax,ax
           mov     word ptr es:[di+8],ax
           mov     word ptr es:[di+10],bx
           mov     sp,bp
           pop     bp
           retf    4
Branch125:
           cmp     bx,si
           je      Branch123
           mov     al,byte ptr es:[bx+di]
           cmp     al,20h
           jb      Branch123
           call    Branch24
           inc     bx
           loop    Branch125
Branch129:
           jmp     short Branch123
Branch126:
           cmp     byte ptr OpCrFlag2,0
           je      Branch123
           mov     byte ptr es:[bx+di],al
           inc     bx
           jmp     short Branch128
Branch124:
           or      bx,bx
           je      Branch129
           mov     al,8
           call    Branch24
           mov     al,20h
           call    Branch24
           mov     al,8
           call    Branch24
           dec     bx
           loop    Branch124
           jmp     Branch123
Branch127:
           mov     al,0Dh
           call    Branch24
           mov     al,0Ah
           call    Branch24
           mov     word ptr es:[bx+di],0A0Dh
           inc     bx
           inc     bx
           jmp     short Branch128
Saved4      db 8Bh,0DCh,36h

; Set Device Handlers.
SetDeviceHandlers:
           les     di,dword ptr [bx+4]
           mov     cx,offset Branch83
           mov     bx,cx
           mov     ax,offset Branch121
           cmp     word ptr es:[di+2],0D7B1h
           je      Branch130
           mov     word ptr es:[di+2],0D7B2h
           mov     ax,offset Branch118
           mov     bx,ax
Branch130:
           mov     word ptr es:[di+20],ax
           mov     word ptr es:[di+22],cs
           mov     word ptr es:[di+24],bx
           mov     word ptr es:[di+26],cs
           mov     word ptr es:[di+28],cx
           mov     word ptr es:[di+30],cs
           xor     ax,ax
           retf    4

; Assign Console.
AssignConsole:
           mov     bx,sp
           les     di,dword ptr ss:[bx+4]
           mov     bx,offset Saved4
           mov     word ptr es:[di+16],bx
           mov     word ptr es:[di+18],cs
           mov     word ptr es:[di+2],0D7B0h
           mov     byte ptr es:[di+48],0
           lea     ax,[di+128]
           mov     word ptr es:[di+14],es
           mov     word ptr es:[di+12],ax
           mov     ax,80h
           mov     word ptr es:[di+4],ax
           dec     ax
           dec     ax
           mov     word ptr Num2,ax
           retf    4

; Init Video.
InitVideo:
           call    Branch38
           call    Branch
           call    GetAdapterType
           mov     byte ptr OpCrFlag5,al
           mov     byte ptr SetuFlag32,0
           cmp     byte ptr OpCrFlag7,1
           je      Branch131
           cmp     byte ptr OpCrFlag4,1
           jne     Branch131
           inc     byte ptr SetuFlag32
Branch131:
           call    Branch45
           retf
Branch132:
           mov     ax,word ptr TimeNum
           mov     es,ax
           mov     di,6Ch
           mov     al,byte ptr es:[di]
           sti
Branch133:
           cmp     al,byte ptr es:[di]
           je      Branch133
           xor     dx,dx
           mov     al,byte ptr es:[di]
           mov     cx,0FFFFh
Branch134:
           call    Branch34
           jne     Branch135
           inc     dx
           jmp     short Branch134
Branch135:
           mov     ax,37h
           xchg    cx,ax
           not     ax
           div     cx
           mov     word ptr Num3,ax
           retf

; Reset Console.
ResetConsole:
           xor     al,al
           mov     byte ptr Flag8,al
           mov     byte ptr Flag2,al
           mov     word ptr MousNum3,50h
           mov     word ptr Num5,50h
           push    cs
           call    InitVideo
           mov     byte ptr InfoFlag171,0
           call    Branch32
           push    dx
           mov     byte ptr InfoFlag171,1
           call    Branch32
           pop     ax
           cmp     ax,dx
           je      Branch136
           mov     byte ptr InfoFlag171,0
Branch136:
           call    Branch37
           mov     dx,offset BiosCursor
           push    ds
           mov     ax,cs
           mov     ds,ax
           mov     ax,251Bh
           int     21h                  ; DOS services
           pop     ds
           push    cs
           call    Branch132
           ret

; Low Video.
LowVideo:
           and     byte ptr MainFlag18,77h
           retf

; High Video.
HighVideo:
           or      byte ptr MainFlag18,8
           retf

; Normal Video.
NormalVideo:
           mov     al,byte ptr Flag6
           mov     byte ptr MainFlag18,al
           retf

; Text Foreground.
TextForeground:
           mov     bx,sp
           mov     al,byte ptr ss:[bx+4]
           test    al,0F0h
           je      Branch137
           and     al,0Fh
           or      al,80h
Branch137:
           and     byte ptr MainFlag18,70h
           or      byte ptr MainFlag18,al
           call    FlushScreen
           retf    2

; Text Background.
TextBackground:
           mov     bx,sp
           mov     al,byte ptr ss:[bx+4]
           and     al,7
           mov     cl,4
           shl     al,cl
           and     byte ptr MainFlag18,8Fh
           or      byte ptr MainFlag18,al
           call    FlushScreen
           retf    2

; Move Cursor.
MoveCursor:
           mov     bx,sp
           mov     dh,byte ptr ss:[bx+4]
           dec     dh
           add     dh,byte ptr Flag
           jb      Branch138
           cmp     dh,byte ptr WindFlag22
           ja      Branch138
           mov     dl,byte ptr ss:[bx+6]
           dec     dl
           add     dl,byte ptr StarFlag25
           jb      Branch138
           cmp     dl,byte ptr WindFlag21
           ja      Branch138
           call    Branch26
Branch138:
           call    FlushScreen
           retf    4

; Move Screen Cursor.
MoveScreenCursor:
           mov     bx,sp
           mov     dh,byte ptr ss:[bx+4]
           dec     dh
           mov     dl,byte ptr ss:[bx+6]
           dec     dl
           call    Branch26
           retf    4

; Return the column relative to the left edge.
CursorCol:
           call    Branch32
           sub     dl,byte ptr StarFlag25
           inc     dl
           xor     ah,ah
           mov     al,dl
           retf

; Return the row relative to the top edge.
CursorRow:
           call    Branch32
           sub     dh,byte ptr Flag
           inc     dh
           xor     ah,ah
           mov     al,dh
           retf

; Get Text Mode.
GetTextMode:
           call    Branch38
           call    Branch
           xor     ax,ax
           test    word ptr OpCrFlag3,100h
           je      Branch139
           inc     ax
Branch139:
           retf
Branch140:
           call    Branch
           mov     bx,sp
           mov     ch,byte ptr ss:[bx+4]
           mov     cl,byte ptr OpCrFlag4
           cmp     cl,3
           jb      Branch141
           mov     ax,1112h
           cmp     ch,1
           je      Branch142
           dec     ax
           cmp     cl,3
           je      Branch142
           mov     ax,1114h
Branch142:
           xor     bl,bl
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           mov     ax,word ptr TimeNum
           mov     es,ax
           mov     di,87h
           shr     ch,1
           jb      Branch143
           and     byte ptr es:[di],0FEh
           mov     cx,607h
           jmp     short Branch144
Branch143:
           or      byte ptr es:[di],1
           mov     cx,507h
Branch144:
           cmp     byte ptr OpCrFlag3,7
           je      Branch145
           mov     ah,1
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
Branch145:
           call    Branch
           mov     ah,12h
           mov     bl,20h
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
Branch141:
           retf    2

; Get Video Mode.
GetVideoMode:
           call    Branch38
           xor     ah,ah
           retf

; Set Text Mode.
SetTextMode:
           mov     bx,sp
           mov     ax,word ptr TimeNum
           mov     es,ax
           and     byte ptr es:[87h],0FEh
           mov     ax,word ptr ss:[bx+4]
           push    ax
           mov     ah,0
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           pop     ax
           test    ax,100h
           je      Branch146
           mov     al,1
           push    ax
           push    cs
           call    Branch140
Branch146:
           call    Branch38
           call    Branch
           call    Branch45
           cmp     byte ptr Flag5,0
           jne     Branch147
           call    Branch37
Branch147:
           retf    2

; Set Window.
SetWindow:
           call    FlushScreen
           mov     bx,sp
           mov     dl,byte ptr ss:[bx+10]
           mov     dh,byte ptr ss:[bx+6]
           mov     cl,byte ptr ss:[bx+8]
           mov     ch,byte ptr ss:[bx+4]
           dec     dl
           dec     dh
           dec     cl
           dec     ch
           cmp     cl,ch
           ja      Branch148
           cmp     dl,dh
           ja      Branch148
           cmp     dh,byte ptr MousNum3
           jae     Branch148
           cmp     ch,byte ptr MousNum4
           jae     Branch148
           call    Branch44
           mov     dx,word ptr StarFlag25
           call    Branch26
Branch148:
           retf    8

; Clear Window.
ClearWindow:
           mov     bh,byte ptr MainFlag18
           mov     cx,word ptr StarFlag25
           mov     dx,word ptr WindFlag21
           xor     al,al
           call    Branch46
           mov     dx,word ptr StarFlag25
           call    Branch26
           call    FlushScreen
           retf

; Delay for the requested number of milliseconds.
WaitMillis:
           mov     bx,sp
           mov     dx,word ptr ss:[bx+4]
           or      dx,dx
           je      Branch149
           mov     ax,word ptr TimeNum
           mov     es,ax
           xor     di,di
           mov     al,byte ptr es:[di]
Branch150:
           mov     cx,word ptr Num3
           call    Branch34
           dec     dx
           jne     Branch150
Branch149:
           retf    2

; Set Cursor Shape.
SetCursorShape:
           mov     bx,sp
           mov     ch,byte ptr ss:[bx+6]
           mov     cl,byte ptr ss:[bx+4]
           mov     ah,1
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           retf    4

; Cursor Shape.
CursorShape:
           call    GetCursorShape
           retf

; Cursor Top.
CursorTop:
           call    GetCursorShape
           xor     al,al
           xchg    ah,al
           retf

; Cursor Bottom.
CursorBottom:
           call    GetCursorShape
           xor     ah,ah
           retf

; Screen Col.
ScreenCol:
           call    Branch32
           inc     dl
           xor     ah,ah
           mov     al,dl
           retf

; Screen Row.
ScreenRow:
           call    Branch32
           inc     dh
           xor     ah,ah
           mov     al,dh
           retf

; Screen Position.
ScreenPosition:
           call    Branch32
           inc     dl
           inc     dh
           mov     ax,dx
           retf

; Shift State.
ShiftState:
           cmp     byte ptr SetuFlag4,1
           jne     Branch151
           mov     ah,12h
           int     16h                  ; Keyboard BIOS
           jmp     short Branch152
Branch151:
           mov     ah,2
           int     16h                  ; Keyboard BIOS
Branch152:
           xor     ah,ah
           retf

; Peek Key.
PeekKey:
           mov     bx,sp
           xor     dx,dx
           cmp     byte ptr SetuFlag4,1
           jne     Branch153
           mov     ah,11h
           int     16h                  ; Keyboard BIOS
           je      Branch154
           cmp     al,0E0h
           jne     Branch155
           xor     al,al
           jmp     short Branch155
Branch153:
           mov     ah,1
           int     16h                  ; Keyboard BIOS
           je      Branch154
Branch155:
           inc     dx
           les     di,dword ptr ss:[bx+4]
           mov     word ptr es:[di],ax
Branch154:
           mov     ax,dx
           retf    4

; Set the speaker frequency in cycles per second.
StartTone:
           mov     bx,sp
           mov     bx,word ptr ss:[bx+4]
           mov     ax,34DCh
           mov     dx,12h
           cmp     dx,bx
           jae     Branch156
           div     bx
           mov     bx,ax
           in      al,61h
           test    al,3
           jne     Branch157
           or      al,3
           out     61h,al
           mov     al,0B6h
           out     43h,al
Branch157:
           mov     al,bl
           out     42h,al
           mov     al,bh
           out     42h,al
Branch156:
           retf    2

; Disconnect the speaker from the timer.
StopTone:
           in      al,61h
           and     al,0FCh
           out     61h,al
           retf

; Select Page.
SelectPage:
           mov     bx,sp
           mov     al,byte ptr ss:[bx+4]
           mov     ah,5
           push    bp
           int     10h                  ; Video BIOS
           pop     bp
           call    Branch38
           retf    2

; Clear To Eol.
ClearToEol:
           call    Branch32
           mov     cx,dx
           mov     dl,byte ptr WindFlag21
           mov     bh,byte ptr MainFlag18
           xor     al,al
           call    Branch46
           retf

; Get Line Bounds.
GetLineBounds:
           call    Branch32
           mov     ch,dh
           mov     cl,byte ptr StarFlag25
           mov     dx,word ptr WindFlag21
           mov     bh,byte ptr MainFlag18
           mov     al,1
           cmp     ch,dh
           jne     Branch158
           xor     al,al
Branch158:
           ret

; Insert Screen Line.
InsertScreenLine:
           call    GetLineBounds
           call    ScrollDown
           retf

; Delete Screen Line.
DeleteScreenLine:
           call    GetLineBounds
           call    Branch46
           retf

; Get Scroll Bounds.
GetScrollBounds:
           mov     bx,sp
           mov     cl,byte ptr ss:[bx+14]
           dec     cl
           mov     ch,byte ptr ss:[bx+12]
           dec     ch
           mov     dl,byte ptr ss:[bx+10]
           dec     dl
           mov     dh,byte ptr ss:[bx+8]
           dec     dh
           mov     al,byte ptr ss:[bx+6]
           mov     bh,byte ptr MainFlag18
           cmp     ch,dh
           jne     Branch159
           xor     al,al
Branch159:
           ret

; Scroll Rect Up.
ScrollRectUp:
           call    GetScrollBounds
           call    Branch46
           retf    0Ah

; Scroll Rect Down.
ScrollRectDown:
           call    GetScrollBounds
           call    ScrollDown
           retf    0Ah

; Read Screen Cell.
ReadScreenCell:
           call    Branch36
           retf

; Read Screen Attr.
ReadScreenAttr:
           call    Branch36
           mov     al,ah
           retf
           db 0,0,0,0,0,0,0
CODE       ENDS
           END
