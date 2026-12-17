**
****
**[](closeenhmetafile().htm)[](introduction.htm)[](closesocket().htm)
| CloseMetafile() | PreviousTopNext |
| --- | --- |

**

**

****

|  | CloseMetafile( <hDC> ) --> hMetafile |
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

|  | <hDC>Metafile device context to be closed. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****

****
****
|  |  |
| --- | --- |

******
****
|  |  |
| --- | --- |

**********

|  | <hMetafile>Handle of metafile |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
**

|  | #include "fivewin.ch" |
| --- | --- |

|  |  |
| --- | --- |

|  | static oWnd |
| --- | --- |

|  |  |
| --- | --- |

|  | function main() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | DEFINE WINDOW oWnd |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | oWnd:bLClicked := {|| play() } |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ACTIVATE WINDOW oWnd |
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

|  |  |
| --- | --- |

|  | function play() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Local hDCMeta |
| --- | --- |

|  |  |
| --- | --- |

|  | Local hMeta |
| --- | --- |

|  |  |
| --- | --- |

|  | Local hDC := oWnd:GetDC() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | hdcMeta = CreateMetaFile() |
| --- | --- |

|  |  |
| --- | --- |

|  | MoveTo(hdcMeta, 10, 10) |
| --- | --- |

|  |  |
| --- | --- |

|  | LineTo(hdcMeta, 100, 100) |
| --- | --- |

|  |  |
| --- | --- |

|  | hmf = CloseMetaFile(hdcMeta) |
| --- | --- |

|  |  |
| --- | --- |

|  | PlayMetaFile(hdc, hmf) |
| --- | --- |

|  |  |
| --- | --- |

|  | DeleteMetaFile(hmf) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | oWnd:ReleaseDC() |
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

|  | SOURCE\WINAPI\METAFILE.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |