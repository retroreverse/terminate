; VT100 graphics, DEC supplemental and national replacement characters.
; The national rows follow # @ [ \ ] ^ _ grave { | } ~ in that order.
; Graphics start at 60h and the supplemental set starts at A0h.
CODE    SEGMENT BYTE PUBLIC
        assume  cs:CODE

; Code page 437, United States.
; DA BF C0 D9 form the corners, C4 and B3 the rules, C5 the cross.
; FE marks the solid square and 9C the pound sign.

        public  VtLineDraw
VtLineDraw label far
                  db  04h, 0B1h, 0FEh, 0FEh, 0FEh, 0FEh, 0F8h, 0F1h, 0FEh, 0FEh, 0D9h, 0BFh, 0DAh, 0C0h, 0C5h, 0C4h  ; 60h-6Fh
                  db  0C4h, 0C4h, 0C4h, 0C4h, 0C3h, 0B4h, 0C1h, 0C2h, 0B3h, 0F3h, 0F2h, 0E3h, 0D8h, 9Ch, 0F9h, ' '  ; 70h-7Fh
        public  VtDecSuppl
VtDecSuppl label far
                  db  ' ', 0ADh, 9Bh, 9Ch, ' ', 9Dh, ' $', 0FEh, 0FEh, 0A6h, 0AEh, '    '  ; A0h-AFh
                  db  0F8h, 0F1h, 0FDh, 0FEh, ' ', 0E6h, 14h, 0F9h, ' ', 0FEh, 0A7h, 0AFh, 0ACh, 0ABh, ' ', 0A8h  ; B0h-BFh
                  db  'AAAA', 8Eh, 8Fh, 92h, 80h, 'T', 90h, 'EEIIII'  ; C0h-CFh
                  db  ' ', 0A5h, 'OOOO', 99h, 92h, 0EDh, 'UUU', 9Ah, 'Y ', 0E1h  ; D0h-DFh
                  db  85h, 0A0h, 83h, 'a', 84h, 86h, 91h, 87h, 8Ah, 82h, 88h, 89h, 8Dh, 0A1h, 8Ch, 8Bh  ; E0h-EFh
                  db  ' ', 0A4h, 95h, 0A2h, 93h, 'o', 94h, 91h, 0EDh, 97h, 0A3h, 96h, 81h, 98h, '  '  ; F0h-FFh

; UK, Dutch, Finnish, French, French Canadian, German, Italian,
; Norwegian/Danish, Spanish, Swedish and Swiss.
        public  VtUk
VtUk label far
                  db  9Ch, '@[\]^_`{|}~'
        public  VtDutch
VtDutch label far
                  db  9Ch, 0FEh, 0FEh, 0ABh, '|^_`', 0FEh, 'f', 0ACh, 0FEh
        public  VtFinnish
VtFinnish label far
                  db  '#@', 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtFrench
VtFrench label far
                  db  9Ch, 85h, 0F8h, 87h, 15h, '^_`', 82h, 97h, 8Ah, 0FEh
        public  VtCanadian
VtCanadian label far
                  db  '#', 85h, 83h, 87h, 88h, 8Ch, '_', 93h, 82h, 97h, 8Ah, 96h
        public  VtGerman
VtGerman label far
                  db  '#', 15h, 8Eh, 99h, 9Ah, '^_`', 84h, 94h, 81h, 0E1h
        public  VtItalian
VtItalian label far
                  db  9Ch, 15h, 0F8h, 87h, 82h, '^_', 97h, 85h, 95h, 8Ah, 8Dh
        public  VtNordic
VtNordic label far
                  db  '#', 8Eh, 92h, 0EDh, 8Fh, 9Ah, '_', 84h, 91h, 0EDh, 86h, 81h
        public  VtSpanish
VtSpanish label far
                  db  9Ch, 15h, 0ADh, 0A5h, 0A8h, '^_`', 0F8h, 0A4h, 87h, '~'
        public  VtSwedish
VtSwedish label far
                  db  '#', 90h, 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtSwiss
VtSwiss label far
                  db  97h, 85h, 82h, 87h, 88h, 8Ch, 8Ah, 93h, 84h, 94h, 81h, 96h

; Code page 850, Multilingual.

        public  VtLineDraw850
VtLineDraw850 label far
                  db  04h, 0B1h, 0FEh, 0FEh, 0FEh, 0FEh, 0F8h, 0F1h, 0FEh, 0FEh, 0D9h, 0BFh, 0DAh, 0C0h, 0C5h, 0C4h  ; 60h-6Fh
                  db  0C4h, 0C4h, 0C4h, 0C4h, 0C3h, 0B4h, 0C1h, 0C2h, 0B3h, 0FEh, 0FEh, 0FEh, 0FEh, 9Ch, 0FAh, ' '  ; 70h-7Fh
        public  VtDecSuppl850
VtDecSuppl850 label far
                  db  ' ', 0ADh, 0BDh, 9Ch, ' ', 0BEh, ' ', 0F5h, 0CFh, 0B8h, 0A6h, 0AEh, '    '  ; A0h-AFh
                  db  0F8h, 0F1h, 0FDh, 0FCh, ' ', 0E6h, 0F4h, 0FAh, ' ', 0FBh, 0A7h, 0AFh, 0ACh, 0ABh, ' ', 0A8h  ; B0h-BFh
                  db  0B7h, 0B5h, 0B6h, 0C7h, 8Eh, 8Fh, 92h, 80h, 0D4h, 90h, 0D2h, 0D3h, 0DEh, 0D6h, 0D7h, 0D8h  ; C0h-CFh
                  db  ' ', 0A5h, 0E3h, 0E0h, 0E2h, 0E5h, 99h, 92h, 9Dh, 0EBh, 0E9h, 0EAh, 9Ah, 'Y ', 0E1h  ; D0h-DFh
                  db  85h, 0A0h, 83h, 0C6h, 84h, 86h, 91h, 87h, 8Ah, 82h, 88h, 89h, 8Dh, 0A1h, 8Ch, 8Bh  ; E0h-EFh
                  db  ' ', 0A4h, 95h, 0A2h, 93h, 0E4h, 94h, 91h, 9Bh, 97h, 0A3h, 96h, 81h, 98h, '  '  ; F0h-FFh

; UK, Dutch, Finnish, French, French Canadian, German, Italian,
; Norwegian/Danish, Spanish, Swedish and Swiss.
        public  VtUk850
VtUk850 label far
                  db  9Ch, '@[\]^_`{|}~'
        public  VtDutch850
VtDutch850 label far
                  db  9Ch, 0F3h, 0FEh, 0ABh, '|^_`', 0F9h, 'f', 0ACh, 0EFh
        public  VtFinnish850
VtFinnish850 label far
                  db  '#@', 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtFrench850
VtFrench850 label far
                  db  9Ch, 85h, 0F8h, 87h, 0F5h, '^_`', 82h, 97h, 8Ah, 0F9h
        public  VtCanadian850
VtCanadian850 label far
                  db  '#', 85h, 83h, 87h, 88h, 8Ch, '_', 93h, 82h, 97h, 8Ah, 96h
        public  VtGerman850
VtGerman850 label far
                  db  '#', 0F5h, 8Eh, 99h, 9Ah, '^_`', 84h, 94h, 81h, 0E1h
        public  VtItalian850
VtItalian850 label far
                  db  9Ch, 0F5h, 0F8h, 87h, 82h, '^_', 97h, 85h, 95h, 8Ah, 8Dh
        public  VtNordic850
VtNordic850 label far
                  db  '#', 8Eh, 92h, 9Dh, 8Fh, 9Ah, '_', 84h, 91h, 9Bh, 86h, 81h
        public  VtSpanish850
VtSpanish850 label far
                  db  9Ch, 0F5h, 0ADh, 0A5h, 0A8h, '^_`', 0F8h, 0A4h, 87h, '~'
        public  VtSwedish850
VtSwedish850 label far
                  db  '#', 90h, 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtSwiss850
VtSwiss850 label far
                  db  97h, 85h, 82h, 87h, 88h, 8Ch, 8Ah, 93h, 84h, 94h, 81h, 96h

; Code page 857, Turkish.

        public  VtLineDraw857
VtLineDraw857 label far
                  db  04h, 0B1h, 0FEh, 0FEh, 0FEh, 0FEh, 0F8h, 0F1h, 0FEh, 0FEh, 0D9h, 0BFh, 0DAh, 0C0h, 0C5h, 0C4h  ; 60h-6Fh
                  db  0C4h, 0C4h, 0C4h, 0C4h, 0C3h, 0B4h, 0C1h, 0C2h, 0B3h, 0FEh, 0FEh, 0FEh, 0FEh, 9Ch, 0FAh, ' '  ; 70h-7Fh
        public  VtDecSuppl857
VtDecSuppl857 label far
                  db  ' ', 0ADh, 0BDh, 9Ch, ' ', 0BEh, ' ', 0F5h, 0CFh, 0B8h, 0D1h, 0AEh, '    '  ; A0h-AFh
                  db  0F8h, 0F1h, 0FDh, 0FCh, ' ', 0E6h, 0F4h, 0FAh, ' ', 0FBh, 0D0h, 0AFh, 0ACh, 0ABh, ' ', 0A8h  ; B0h-BFh
                  db  0B7h, 0B5h, 0B6h, 0C7h, 8Eh, 8Fh, 92h, 80h, 0D4h, 90h, 0D2h, 0D3h, 0DEh, 0D6h, 0D7h, 0D8h  ; C0h-CFh
                  db  ' ', 0A5h, 0E3h, 0E0h, 0E2h, 0E5h, 99h, 92h, 9Dh, 0EBh, 0E9h, 0EAh, 9Ah, 'Y ', 0E1h  ; D0h-DFh
                  db  85h, 0A0h, 83h, 0C6h, 84h, 86h, 91h, 87h, 8Ah, 82h, 88h, 89h, 'i', 0A1h, 8Ch, 8Bh  ; E0h-EFh
                  db  ' ', 0A4h, 95h, 0A2h, 93h, 0E4h, 94h, 91h, 9Bh, 97h, 0A3h, 96h, 81h, 0EDh, '  '  ; F0h-FFh

; UK, Dutch, Finnish, French, French Canadian, German, Italian,
; Norwegian/Danish, Spanish, Swedish and Swiss.
        public  VtUk857
VtUk857 label far
                  db  9Ch, '@[\]^_`{|}~'
        public  VtDutch857
VtDutch857 label far
                  db  9Ch, 0F3h, 0FEh, 0ABh, '|^_`', 0F9h, 'f', 0ACh, 0EFh
        public  VtFinnish857
VtFinnish857 label far
                  db  '#@', 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtFrench857
VtFrench857 label far
                  db  9Ch, 85h, 0F8h, 87h, 0F5h, '^_`', 82h, 97h, 8Ah, 0F9h
        public  VtCanadian857
VtCanadian857 label far
                  db  '#', 85h, 83h, 87h, 88h, 8Ch, '_', 93h, 82h, 97h, 8Ah, 96h
        public  VtGerman857
VtGerman857 label far
                  db  '#', 0F5h, 8Eh, 99h, 9Ah, '^_`', 84h, 94h, 81h, 0E1h
        public  VtItalian857
VtItalian857 label far
                  db  9Ch, 0F5h, 0F8h, 87h, 82h, '^_', 97h, 85h, 95h, 8Ah, 'i'
        public  VtNordic857
VtNordic857 label far
                  db  '#', 8Eh, 92h, 9Dh, 8Fh, 9Ah, '_', 84h, 91h, 9Bh, 86h, 81h
        public  VtSpanish857
VtSpanish857 label far
                  db  9Ch, 0F5h, 0ADh, 0A5h, 0A8h, '^_`', 0F8h, 0A4h, 87h, '~'
        public  VtSwedish857
VtSwedish857 label far
                  db  '#', 90h, 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtSwiss857
VtSwiss857 label far
                  db  97h, 85h, 82h, 87h, 88h, 8Ch, 8Ah, 93h, 84h, 94h, 81h, 96h

; Code page 860, Portuguese.

        public  VtLineDraw860
VtLineDraw860 label far
                  db  04h, 0B1h, 0FEh, 0FEh, 0FEh, 0FEh, 0F8h, 0F1h, 0FEh, 0FEh, 0D9h, 0BFh, 0DAh, 0C0h, 0C5h, 0C4h  ; 60h-6Fh
                  db  0C4h, 0C4h, 0C4h, 0C4h, 0C3h, 0B4h, 0C1h, 0C2h, 0B3h, 0F3h, 0F2h, 0E3h, 0D8h, 9Ch, 0F9h, ' '  ; 70h-7Fh
        public  VtDecSuppl860
VtDecSuppl860 label far
                  db  ' ', 0ADh, 9Bh, 9Ch, ' ', 0FEh, ' ', 15h, 0FEh, 0FEh, 0A6h, 0AEh, '    '  ; A0h-AFh
                  db  0F8h, 0F1h, 0FDh, 0FEh, ' ', 0E6h, 14h, 0F9h, ' ', 0FEh, 0A7h, 0AFh, 0ACh, 0ABh, ' ', 0A8h  ; B0h-BFh
                  db  91h, 86h, 8Fh, 8Eh, 'AA', 0FEh, 80h, 92h, 90h, 89h, 'E', 98h, 8Bh, 'II'  ; C0h-CFh
                  db  ' ', 0A5h, 0A9h, 9Fh, 8Ch, 99h, 'O', 0FEh, 0EDh, 9Dh, 96h, 'U', 9Ah, 'Y ', 0E1h  ; D0h-DFh
                  db  85h, 0A0h, 83h, 84h, 'aa', 0FEh, 87h, 8Ah, 82h, 88h, 'e', 8Dh, 0A1h, 'ii'  ; E0h-EFh
                  db  ' ', 0A4h, 95h, 0A2h, 93h, 94h, 'o', 0FEh, 0EDh, 97h, 0A3h, 'u', 81h, 'y  '  ; F0h-FFh

; UK, Dutch, Finnish, French, French Canadian, German, Italian,
; Norwegian/Danish, Spanish, Swedish and Swiss.
        public  VtUk860
VtUk860 label far
                  db  9Ch, '@[\]^_`{|}~'
        public  VtDutch860
VtDutch860 label far
                  db  9Ch, 0FEh, 0FEh, 0ABh, '|^_`', 0FEh, 'f', 0ACh, 0FEh
        public  VtFinnish860
VtFinnish860 label far
                  db  '#@AOA', 9Ah, '_', 82h, 'aoa', 81h
        public  VtFrench860
VtFrench860 label far
                  db  9Ch, 85h, 0F8h, 87h, 15h, '^_`', 82h, 97h, 8Ah, 0FEh
        public  VtCanadian860
VtCanadian860 label far
                  db  '#', 85h, 83h, 87h, 88h, 'i_', 93h, 82h, 97h, 8Ah, 'u'
        public  VtGerman860
VtGerman860 label far
                  db  '#', 15h, 'AO', 9Ah, '^_`ao', 81h, 0E1h
        public  VtItalian860
VtItalian860 label far
                  db  9Ch, 15h, 0F8h, 87h, 82h, '^_', 97h, 85h, 95h, 8Ah, 8Dh
        public  VtNordic860
VtNordic860 label far
                  db  '#A', 0FEh, 0EDh, 'A', 9Ah, '_a', 0FEh, 0EDh, 'a', 81h
        public  VtSpanish860
VtSpanish860 label far
                  db  9Ch, 15h, 0ADh, 0A5h, 0A8h, '^_`', 0F8h, 0A4h, 87h, '~'
        public  VtSwedish860
VtSwedish860 label far
                  db  '#', 90h, 'AOA', 9Ah, '_', 82h, 'aoa', 81h
        public  VtSwiss860
VtSwiss860 label far
                  db  97h, 85h, 82h, 87h, 88h, 'i', 8Ah, 93h, 'ao', 81h, 'u'

; Code page 863, Canadian French.

        public  VtLineDraw863
VtLineDraw863 label far
                  db  04h, 0B1h, 0FEh, 0FEh, 0FEh, 0FEh, 0F8h, 0F1h, 0FEh, 0FEh, 0D9h, 0BFh, 0DAh, 0C0h, 0C5h, 0C4h  ; 60h-6Fh
                  db  0C4h, 0C4h, 0C4h, 0C4h, 0C3h, 0B4h, 0C1h, 0C2h, 0B3h, 0F3h, 0F2h, 0E3h, 0D8h, 9Ch, 0F9h, ' '  ; 70h-7Fh
        public  VtDecSuppl863
VtDecSuppl863 label far
                  db  ' ', 0FEh, 9Bh, 9Ch, ' ', 0FEh, ' ', 8Fh, 98h, 0FEh, 0FEh, 0AEh, '    '  ; A0h-AFh
                  db  0F8h, 0F1h, 0FDh, 0A6h, ' ', 0E6h, 86h, 0F9h, ' ', 0FEh, 0FEh, 0AFh, 0ACh, 0ABh, ' ', 0FEh  ; B0h-BFh
                  db  8Eh, 'A', 84h, 'AAA', 0FEh, 80h, 91h, 90h, 92h, 94h, 'II', 0A8h, 95h  ; C0h-CFh
                  db  ' NOO', 99h, 'OO', 0FEh, 0EDh, 9Dh, 'U', 9Eh, 9Ah, 'Y ', 0E1h  ; D0h-DFh
                  db  85h, 'a', 83h, 'aaa', 0FEh, 87h, 8Ah, 82h, 88h, 89h, 'ii', 8Ch, 8Bh  ; E0h-EFh
                  db  ' no', 0A2h, 93h, 'oo', 0FEh, 0EDh, 97h, 0A3h, 96h, 81h, 'y  '  ; F0h-FFh

; UK, Dutch, Finnish, French, French Canadian, German, Italian,
; Norwegian/Danish, Spanish, Swedish and Swiss.
        public  VtUk863
VtUk863 label far
                  db  9Ch, '@[\]^_`{|}~'
        public  VtDutch863
VtDutch863 label far
                  db  9Ch, 0ADh, 0FEh, 0ABh, '|^_`', 0FEh, 'f', 0ACh, 0A1h
        public  VtFinnish863
VtFinnish863 label far
                  db  '#@AOA', 9Ah, '_', 82h, 'aoa', 81h
        public  VtFrench863
VtFrench863 label far
                  db  9Ch, 85h, 0F8h, 87h, 8Fh, '^_`', 82h, 97h, 8Ah, 0FEh
        public  VtCanadian863
VtCanadian863 label far
                  db  '#', 85h, 83h, 87h, 88h, 8Ch, '_', 93h, 82h, 97h, 8Ah, 96h
        public  VtGerman863
VtGerman863 label far
                  db  '#', 8Fh, 'AO', 9Ah, '^_`ao', 81h, 0E1h
        public  VtItalian863
VtItalian863 label far
                  db  9Ch, 8Fh, 0F8h, 87h, 82h, '^_', 97h, 85h, 95h, 8Ah, 'i'
        public  VtNordic863
VtNordic863 label far
                  db  '#A', 0FEh, 0EDh, 'A', 9Ah, '_a', 0FEh, 0EDh, 'a', 81h
        public  VtSpanish863
VtSpanish863 label far
                  db  9Ch, 8Fh, 0FEh, 'N', 0FEh, '^_`', 0F8h, 'n', 87h, '~'
        public  VtSwedish863
VtSwedish863 label far
                  db  '#', 90h, 'AOA', 9Ah, '_', 82h, 'aoa', 81h
        public  VtSwiss863
VtSwiss863 label far
                  db  97h, 85h, 82h, 87h, 88h, 8Ch, 8Ah, 93h, 'ao', 81h, 96h

; Code page 865, Nordic.

        public  VtLineDraw865
VtLineDraw865 label far
                  db  04h, 0B1h, 0FEh, 0FEh, 0FEh, 0FEh, 0F8h, 0F1h, 0FEh, 0FEh, 0D9h, 0BFh, 0DAh, 0C0h, 0C5h, 0C4h  ; 60h-6Fh
                  db  0C4h, 0C4h, 0C4h, 0C4h, 0C3h, 0B4h, 0C1h, 0C2h, 0B3h, 0F3h, 0F2h, 0E3h, 0D8h, 9Ch, 0F9h, ' '  ; 70h-7Fh
        public  VtDecSuppl865
VtDecSuppl865 label far
                  db  ' ', 0ADh, 0FEh, 9Ch, ' ', 0FEh, ' ', 15h, 0AFh, 0FEh, 0A6h, 0AEh, '    '  ; A0h-AFh
                  db  0F8h, 0F1h, 0FDh, 0FEh, ' ', 0E6h, 14h, 0F9h, ' ', 0FEh, 0A7h, 0FEh, 0ACh, 0ABh, ' ', 0A8h  ; B0h-BFh
                  db  'AAAA', 8Eh, 8Fh, 92h, 80h, 'E', 90h, 'EEIIII'  ; C0h-CFh
                  db  ' ', 0A5h, 'OOOO', 99h, 92h, 9Dh, 'UUU', 9Ah, 'Y ', 0E1h  ; D0h-DFh
                  db  85h, 0A0h, 83h, 'a', 84h, 86h, 91h, 87h, 8Ah, 82h, 88h, 89h, 8Dh, 0A1h, 8Ch, 8Bh  ; E0h-EFh
                  db  ' ', 0A4h, 95h, 0A2h, 93h, 'o', 94h, 91h, 9Bh, 97h, 0A3h, 96h, 81h, 98h, '  '  ; F0h-FFh

; UK, Dutch, Finnish, French, French Canadian, German, Italian,
; Norwegian/Danish, Spanish, Swedish and Swiss.
        public  VtUk865
VtUk865 label far
                  db  9Ch, '@[\]^_`{|}~'
        public  VtDutch865
VtDutch865 label far
                  db  9Ch, 0FEh, 0FEh, 0ABh, '|^_`', 0FEh, 'f', 0ACh, 0FEh
        public  VtFinnish865
VtFinnish865 label far
                  db  '#@', 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtFrench865
VtFrench865 label far
                  db  9Ch, 85h, 0F8h, 87h, 15h, '^_`', 82h, 97h, 8Ah, 0FEh
        public  VtCanadian865
VtCanadian865 label far
                  db  '#', 85h, 83h, 87h, 88h, 8Ch, '_', 93h, 82h, 97h, 8Ah, 96h
        public  VtGerman865
VtGerman865 label far
                  db  '#', 15h, 8Eh, 99h, 9Ah, '^_`', 84h, 94h, 81h, 0E1h
        public  VtItalian865
VtItalian865 label far
                  db  9Ch, 15h, 0F8h, 87h, 82h, '^_', 97h, 85h, 95h, 8Ah, 8Dh
        public  VtNordic865
VtNordic865 label far
                  db  '#', 8Eh, 92h, 9Dh, 8Fh, 9Ah, '_', 84h, 91h, 9Bh, 86h, 81h
        public  VtSpanish865
VtSpanish865 label far
                  db  9Ch, 15h, 0ADh, 0A5h, 0A8h, '^_`', 0F8h, 0A4h, 87h, '~'
        public  VtSwedish865
VtSwedish865 label far
                  db  '#', 90h, 8Eh, 99h, 8Fh, 9Ah, '_', 82h, 84h, 94h, 86h, 81h
        public  VtSwiss865
VtSwiss865 label far
                  db  97h, 85h, 82h, 87h, 88h, 8Ch, 8Ah, 93h, 84h, 94h, 81h, 96h
                  db  8 dup (0)
CODE    ENDS
        end
