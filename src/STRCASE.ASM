; DOS country tables and case conversion.
LOCALS
DATA       SEGMENT WORD PUBLIC
           EXTRN   DosLower:BYTE
           EXTRN   DefFlag5:BYTE
           EXTRN   StrCBuf3:BYTE
           EXTRN   StrCNum2:BYTE
           EXTRN   DefNum5:BYTE
DATA       ENDS
CODE       SEGMENT BYTE PUBLIC
           ASSUME  CS:CODE,DS:DATA
           PUBLIC  InitCountryTable
           PUBLIC  CountryUpper
           PUBLIC  CountryLower
           PUBLIC  UpperText


; Init Country Table.
InitCountryTable:
           push    bp
           mov     bp,sp
           sub     sp,22h
           mov     ah,30h
           int     21h                  ; DOS services
           cmp     al,2
           jbe     Branch
           mov     ax,3800h
           mov     dx,sp
           push    ds
           push    ss
           pop     ds
           int     21h                  ; DOS services
           pop     ds
           jb      Branch
           mov     ax,word ptr [bp-14]
           mov     word ptr DefNum5,ax
           mov     ax,word ptr [bp-16]
           mov     word ptr StrCNum2,ax
Branch:
           mov     sp,bp
           pop     bp
           ret
Branch2:
           cmp     al,80h
           jb      Branch3
           cmp     al,0A5h
           ja      Branch4
           sub     al,80h
           mov     bx,offset StrCBuf3
           push    ds
           push    ax
           mov     ax,SEG DATA
           mov     ds,ax
           pop     ax
           xlat    byte ptr [bx]
           pop     ds
           jmp     short Branch4
Branch3:
           cmp     al,61h
           jb      Branch4
           cmp     al,7Ah
           ja      Branch4
           sub     al,20h
Branch4:
           retf

; Country Upper.
CountryUpper:
           mov     bx,sp
           mov     al,byte ptr ss:[bx+4]
           push    cs
           call    Branch2
           retf    2
Branch5:
           cmp     al,80h
           jb      Branch6
           cmp     al,0A5h
           ja      Branch7
           sub     al,80h
           mov     bx,offset DosLower
           push    ds
           push    ax
           mov     ax,SEG DATA
           mov     ds,ax
           pop     ax
           xlat    byte ptr [bx]
           pop     ds
           jmp     short Branch7
Branch6:
           cmp     al,41h
           jb      Branch7
           cmp     al,5Ah
           ja      Branch7
           add     al,20h
Branch7:
           retf

; Country Lower.
CountryLower:
           mov     bx,sp
           mov     al,byte ptr ss:[bx+4]
           push    cs
           call    Branch5
           retf    2
Branch8:
           mov     dx,offset Branch5
           jmp     short Branch9

; Upper Text.
UpperText:
           mov     dx,offset Branch2
Branch9:
           mov     bx,sp
           push    ds
           cld
           lds     si,dword ptr ss:[bx+4]
           les     di,dword ptr ss:[bx+8]
           lodsb
           stosb
           xor     ch,ch
           mov     cl,al
           jcxz    Branch10
Branch11:
           lodsb
           push    cs
           call    dx
           stosb
           loop    Branch11
Branch10:
           pop     ds
           retf    4
Branch12:
           push    bp
           mov     bp,sp
           push    ds
           mov     al,byte ptr DefFlag5
           lds     si,dword ptr [bp+12]
           les     di,dword ptr [bp+8]
           mov     cx,word ptr [bp+6]
           jcxz    Branch13
           mov     dx,ds
           mov     bx,es
           cmp     al,1
           jb      Branch14
           cmp     bx,dx
           je      Branch15
           jmp     short Branch16
Branch14:
           cmp     bx,dx
           je      Branch15
           push    cx
           mov     ax,si
           mov     cl,4
           shr     ax,cl
           add     dx,ax
           and     si,0Fh
           mov     ax,di
           mov     cl,4
           shr     ax,cl
           add     bx,ax
           and     di,0Fh
           pop     cx
           mov     ds,dx
           mov     es,bx
           cmp     dx,bx
           ja      Branch16
           jb      Branch17
Branch15:
           cmp     si,di
           ja      Branch16
Branch17:
           std
           add     si,cx
           add     di,cx
           dec     si
           dec     di
           test    di,1
           jne     Branch18
           movsb
           dec     cx
Branch18:
           dec     si
           dec     di
           shr     cx,1
           rep movsw
           jae     Branch13
           inc     si
           inc     di
           jmp     short Branch19
Branch16:
           cld
           test    di,1
           je      Branch20
           movsb
           dec     cx
Branch20:
           shr     cx,1
           rep movsw
           jae     Branch13
Branch19:
           movsb
Branch13:
           pop     ds
           pop     bp
           retf    0Ah
           db 0,0,0,0
CODE       ENDS
           END
