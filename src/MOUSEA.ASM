; Mouse events and text coordinates.
LOCALS
DATA       SEGMENT WORD PUBLIC
           EXTRN   MousNum:BYTE
           EXTRN   DefNum:BYTE
           EXTRN   MousFlag:BYTE
           EXTRN   MousFlag2:BYTE
           EXTRN   SetuFlag3:BYTE
           EXTRN   DialFlag7:BYTE
           EXTRN   MouseKeys:BYTE
           EXTRN   MainFlag7:BYTE
           EXTRN   DefFlag6:BYTE
           EXTRN   UtilNum7:BYTE
           EXTRN   DefFlag7:BYTE
           EXTRN   DefFlag8:BYTE
           EXTRN   DefFlag9:BYTE
           EXTRN   DefFlag10:BYTE
           EXTRN   MousNum2:BYTE
           EXTRN   MousNum3:BYTE
           EXTRN   MousNum4:BYTE
DATA       ENDS
CODE       SEGMENT BYTE PUBLIC
           ASSUME  CS:CODE,DS:DATA
           PUBLIC  ResetMouse
           PUBLIC  ShowPointer
           PUBLIC  HidePointer
           PUBLIC  NoMouseEvent
           PUBLIC  SetMouseWindow
           PUBLIC  MouseStateSize
           PUBLIC  SaveMouseState
           PUBLIC  RestoreMouseState
           PUBLIC  SetMouseHandler
           PUBLIC  MouseEvent
           PUBLIC  GetMouseState
           PUBLIC  MouseCol
           PUBLIC  MouseRow
           PUBLIC  SetMousePos
           PUBLIC  MousePress
           PUBLIC  MouseRelease
           PUBLIC  MouseMotion
           PUBLIC  SetMouseRatio
           PUBLIC  SetMousePage
           PUBLIC  GetMousePage


; Reset Mouse.
ResetMouse:
           mov     byte ptr UtilNum7,0
           mov     byte ptr MainFlag7,0
           mov     byte ptr MousNum2,0
           mov     byte ptr DefFlag6,0
           mov     word ptr DefNum,0
           mov     word ptr MousNum,0
           mov     byte ptr MousFlag,0
           mov     byte ptr MousFlag2,0
           mov     byte ptr SetuFlag3,0
           mov     ax,3533h
           int     21h                  ; DOS services
           mov     ax,es
           or      bx,ax
           je      Branch
           mov     ax,0
           int     33h                  ; Mouse driver
           cmp     ax,0FFFFh
           jne     Branch
           inc     byte ptr MainFlag7
           mov     byte ptr DefFlag6,bl
Branch:
           retf

; Show Pointer.
ShowPointer:
           cmp     byte ptr MainFlag7,1
           je      Branch2
           xor     ax,ax
           retf
Branch2:
           mov     byte ptr UtilNum7,1
           mov     ax,1
           int     33h                  ; Mouse driver
           retf

; Hide Pointer.
HidePointer:
           mov     byte ptr UtilNum7,0
           cmp     byte ptr MainFlag7,1
           je      Branch3
           xor     ax,ax
           retf
Branch3:
           mov     ax,2
           int     33h                  ; Mouse driver
           retf
Branch4:
           dec     bl
           mov     al,8
           mul     bl
           ret
Branch5:
           dec     bl
           mov     al,8
           cmp     byte ptr MousNum3,50h
           jae     Branch6
           mov     al,10h
Branch6:
           mul     bl
           ret

; No Mouse Event.
NoMouseEvent:
           ret
Branch7:
           push    bx
           cmp     ax,0
           jg      Branch8
           mov     al,byte ptr DefFlag8
           jmp     short Branch9
Branch8:
           mov     bl,8
           div     bl
Branch9:
           sub     al,byte ptr DefFlag8
           inc     al
           pop     bx
           ret
Branch10:
           push    bx
           cmp     ax,0
           jg      Branch11
           mov     al,byte ptr DefFlag7
           jmp     short Branch12
Branch11:
           mov     bl,8
           cmp     byte ptr MousNum3,50h
           jae     Branch13
           mov     bl,10h
Branch13:
           div     bl
Branch12:
           sub     al,byte ptr DefFlag7
           inc     al
           pop     bx
           ret

; Set Mouse Window.
SetMouseWindow:
           cmp     byte ptr MainFlag7,1
           je      Branch14
           xor     ax,ax
           retf    8
Branch14:
           push    bp
           mov     bp,sp
           mov     bl,byte ptr [bp+12]
           dec     bl
           mov     bh,byte ptr [bp+8]
           dec     bh
           cmp     bl,bh
           ja      Branch15
           cmp     bh,byte ptr MousNum3
           jae     Branch15
           mov     al,byte ptr [bp+10]
           dec     al
           mov     ah,byte ptr [bp+6]
           dec     ah
           cmp     al,ah
           ja      Branch15
           cmp     ah,byte ptr MousNum4
           jae     Branch15
           mov     byte ptr DefFlag7,bl
           mov     byte ptr DefFlag8,al
           inc     bh
           mov     byte ptr DefFlag9,bh
           inc     ah
           mov     byte ptr DefFlag10,ah
           inc     bl
           call    Branch5
           mov     cx,ax
           mov     bl,byte ptr [bp+8]
           call    Branch5
           mov     dx,ax
           mov     ax,7
           int     33h                  ; Mouse driver
           mov     bl,byte ptr [bp+10]
           call    Branch4
           mov     cx,ax
           mov     bl,byte ptr [bp+6]
           call    Branch4
           mov     dx,ax
           mov     ax,8
           int     33h                  ; Mouse driver
Branch15:
           mov     sp,bp
           pop     bp
           retf    8

; Mouse State Size.
MouseStateSize:
           cmp     byte ptr MainFlag7,1
           je      Branch16
           xor     ax,ax
           retf
Branch16:
           xor     bx,bx
           mov     ax,15h
           int     33h                  ; Mouse driver
           mov     ax,bx
           retf

; Save Mouse State.
SaveMouseState:
           cmp     byte ptr MainFlag7,1
           je      Branch17
           xor     ax,ax
           retf    4
Branch17:
           push    bp
           mov     bp,sp
           les     dx,dword ptr [bp+6]
           mov     ax,16h
           int     33h                  ; Mouse driver
           mov     sp,bp
           pop     bp
           retf    4

; Restore Mouse State.
RestoreMouseState:
           cmp     byte ptr MainFlag7,1
           je      Branch18
           xor     ax,ax
           retf    4
Branch18:
           push    bp
           mov     bp,sp
           les     dx,dword ptr [bp+6]
           mov     ax,17h
           int     33h                  ; Mouse driver
           mov     sp,bp
           pop     bp
           retf    4

; Set Mouse Handler.
SetMouseHandler:
           cmp     byte ptr MainFlag7,1
           je      Branch19
           xor     ax,ax
           retf    6
Branch19:
           push    bp
           mov     bp,sp
           mov     cx,word ptr [bp+10]
           les     dx,dword ptr [bp+6]
           mov     ax,0Ch
           int     33h                  ; Mouse driver
           mov     sp,bp
           pop     bp
           retf    6

; Mouse Event.
MouseEvent:
           push    ax
           push    bx
           push    cx
           push    dx
           push    si
           push    di
           push    ds
           push    es
           push    bp
           mov     si,SEG DATA
           mov     ds,si
           push    ax
           mov     byte ptr MousFlag2,al
           mov     byte ptr SetuFlag3,bl
           mov     ax,cx
           call    Branch10
           mov     byte ptr DialFlag7,al
           mov     ax,dx
           call    Branch7
           mov     byte ptr MouseKeys,al
           pop     ax
           test    byte ptr MousFlag,al
           je      Branch20
           les     di,dword ptr MousNum
           mov     si,es
           or      si,di
           je      Branch20
           call    dword ptr MousNum
Branch20:
           pop     bp
           pop     es
           pop     ds
           pop     di
           pop     si
           pop     dx
           pop     cx
           pop     bx
           pop     ax
           retf

; Get Mouse State.
GetMouseState:
           cmp     byte ptr MainFlag7,1
           je      Branch21
           xor     ax,ax
           retf    0Ch
Branch21:
           push    bp
           mov     bp,sp
           mov     ax,3
           int     33h                  ; Mouse driver
           mov     al,bl
           les     di,dword ptr [bp+6]
           stosb
           mov     ax,cx
           call    Branch10
           les     di,dword ptr [bp+14]
           stosb
           mov     ax,dx
           call    Branch7
           les     di,dword ptr [bp+10]
           stosb
           mov     sp,bp
           pop     bp
           retf    0Ch

; Mouse Col.
MouseCol:
           cmp     byte ptr MainFlag7,1
           je      Branch22
           xor     ax,ax
           retf
Branch22:
           mov     ax,3
           int     33h                  ; Mouse driver
           mov     ax,cx
           call    Branch10
           mov     byte ptr DialFlag7,al
           retf

; Mouse Row.
MouseRow:
           cmp     byte ptr MainFlag7,1
           je      Branch23
           xor     ax,ax
           retf
Branch23:
           mov     ax,3
           int     33h                  ; Mouse driver
           mov     ax,dx
           call    Branch7
           mov     byte ptr MouseKeys,al
           retf

; Set Mouse Pos.
SetMousePos:
           cmp     byte ptr MainFlag7,1
           je      Branch24
           xor     ax,ax
           retf    4
Branch24:
           push    bp
           mov     bp,sp
           mov     cl,byte ptr [bp+6]
           add     cl,byte ptr DefFlag8
           cmp     cl,byte ptr DefFlag10
           ja      Branch25
           mov     bl,byte ptr [bp+8]
           add     bl,byte ptr DefFlag7
           cmp     bl,byte ptr DefFlag9
           ja      Branch25
           call    Branch5
           mov     bl,cl
           mov     cx,ax
           call    Branch4
           mov     dx,ax
           mov     ax,4
           int     33h                  ; Mouse driver
           push    cs
           call    MouseCol
           push    cs
           call    MouseRow
Branch25:
           mov     sp,bp
           pop     bp
           retf    4

; Mouse Press.
MousePress:
           cmp     byte ptr MainFlag7,1
           je      Branch26
           xor     ax,ax
           retf    0Eh
Branch26:
           push    bp
           mov     bp,sp
           mov     bl,byte ptr [bp+18]
           dec     bl
           xor     bh,bh
           mov     ax,5
           int     33h                  ; Mouse driver
           les     di,dword ptr [bp+14]
           mov     word ptr es:[di],bx
           mov     ax,cx
           call    Branch10
           les     di,dword ptr [bp+10]
           stosb
           mov     ax,dx
           call    Branch7
           les     di,dword ptr [bp+6]
           stosb
           xor     al,al
           or      bx,bx
           je      Branch27
           inc     al
Branch27:
           mov     sp,bp
           pop     bp
           retf    0Eh

; Mouse Release.
MouseRelease:
           cmp     byte ptr MainFlag7,1
           je      Branch28
           xor     ax,ax
           retf    0Eh
Branch28:
           push    bp
           mov     bp,sp
           mov     bl,byte ptr [bp+18]
           dec     bl
           xor     bh,bh
           mov     ax,6
           int     33h                  ; Mouse driver
           les     di,dword ptr [bp+14]
           mov     word ptr es:[di],bx
           mov     ax,cx
           call    Branch10
           les     di,dword ptr [bp+10]
           stosb
           mov     ax,dx
           call    Branch7
           les     di,dword ptr [bp+6]
           stosb
           xor     al,al
           or      bx,bx
           je      Branch29
           inc     al
Branch29:
           mov     sp,bp
           pop     bp
           retf    0Eh
Branch30:
           xor     bx,bx
           jmp     short Branch31
           db 0BBh,1,0
Branch31:
           cmp     byte ptr MainFlag7,1
           je      Branch32
           xor     ax,ax
           retf    4
Branch32:
           push    bp
           mov     bp,sp
           mov     cx,word ptr [bp+8]
           mov     dx,word ptr [bp+6]
           mov     ax,0Ah
           int     33h                  ; Mouse driver
           mov     sp,bp
           pop     bp
           retf    4

; Mouse Motion.
MouseMotion:
           cmp     byte ptr MainFlag7,1
           je      Branch33
           xor     ax,ax
           retf    8
Branch33:
           push    bp
           mov     bp,sp
           mov     ax,0Bh
           int     33h                  ; Mouse driver
           les     di,dword ptr [bp+10]
           mov     word ptr es:[di],cx
           les     di,dword ptr [bp+6]
           mov     word ptr es:[di],dx
           mov     sp,bp
           pop     bp
           retf    8

; Set Mouse Ratio.
SetMouseRatio:
           cmp     byte ptr MainFlag7,1
           je      Branch34
           xor     ax,ax
           retf    4
Branch34:
           push    bp
           mov     bp,sp
           mov     ax,7FFFh
           mov     cx,word ptr [bp+8]
           and     cx,ax
           mov     dx,word ptr [bp+6]
           and     dx,ax
           mov     ax,0Fh
           int     33h                  ; Mouse driver
           mov     sp,bp
           pop     bp
           retf    4

; Set Mouse Page.
SetMousePage:
           cmp     byte ptr MainFlag7,1
           je      Branch35
           xor     ax,ax
           retf    2
Branch35:
           push    bp
           mov     bp,sp
           mov     bl,byte ptr [bp+6]
           xor     bh,bh
           mov     ax,1Dh
           int     33h                  ; Mouse driver
           mov     sp,bp
           pop     bp
           retf    2

; Get Mouse Page.
GetMousePage:
           cmp     byte ptr MainFlag7,1
           je      Branch36
           xor     ax,ax
           retf
Branch36:
           mov     ax,1Eh
           int     33h                  ; Mouse driver
           mov     ax,bx
           retf
           db 0,0
CODE       ENDS
           END
