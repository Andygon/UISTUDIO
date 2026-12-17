[](introduction.htm)[](pen.htm)[](radiobuttons.htm)
| Printer | TopPreviousNext |
| --- | --- |

| Important: | Ifyou want a specific dimensionfor that font independently from the printer used, you must specify the OF ... clause when creating the font, and after the printer object has been created: |
| --- | --- |

local oPrn, oFont

PRINToPrn

DEFINEFONToFontNAME"Arial"SIZE0, -8 OF oPrn

PAGE

...

ENDPAGE

ENDPRINT

oFont:End()

| Important: | You have to :End() the font object once you have finished and completed your printout work. |
| --- | --- |

<nWidth>A specific printer units width to use when printing the <cText> value. It is an optional parameter.

<nClrText>An optional color to use when printing the <cText> value. It is an optional parameter.

CLAUSES

PAGEStarts a new page

ENDPAGEEnds the current printed page

ENDPRINTEnds printing

FROM USERLets the user interactively select the printer to use. If you don't specify this clause, FiveWin will use the default printer installed in your system.

PREVIEWInvokes the FiveWin preview system, which lets the user interactively preview the printout before sending it to the printer.

MODALStop the flow of the program until the preview window is closed

| Important: | You have to :End() the font object once you have finished and completed your printout work. | You have to :End() the font object once you have finished and completed your printout work. |
| --- | --- | --- |