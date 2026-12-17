**
****
**[](endpaint().htm)[](introduction.htm)[](escape().htm)
| EnumFontFamilies() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | EnumFontFamilies( <hDC>, <cFamily>, <bCallBack> ) --> uVal |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

********

|  | <hDC>Device context |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cFamily>Family name of the desired fonts |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <bCallBack>Codeblock to be executed inside the function |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | It returns the last value returned by the codeblock bCallBack. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\TESTFFAM.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | // EnumFontFamilies() sample |
| --- | --- |

|  |  |
| --- | --- |

|  | #include "FiveWin.ch" |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | function Main() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | local oPrn |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | PRINTER oPrn |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | EnumFontFamilies( oPrn:hDC,,; |
| --- | --- |

|  |  |
| --- | --- |

|  | { | aLogFont, aPhyFont, nType | ; |
| --- | --- |

|  |  |
| --- | --- |

|  | MsgInfo( aLogFont[ 14 ] ),; |
| --- | --- |

|  |  |
| --- | --- |

|  | MsgInfo( Len( aPhyFont ) ),; |
| --- | --- |

|  |  |
| --- | --- |

|  | MsgInfo( nType ) } ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ENDPRINT |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | MsgInfo( "ok" ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | return nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\PRINTDC.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |