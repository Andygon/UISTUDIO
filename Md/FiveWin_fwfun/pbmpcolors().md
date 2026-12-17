**
****
**[](palbtnpaint().htm)[](introduction.htm)[](pbmpheigh().htm)
| pBmpColors() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | pBmpColors( <hBmpPal> ) --> nColors |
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

|  | <hBmpPal>LONG obtained with the function PalBmpRead or PalBmpLoad formed by two Handles. One corresponding to the reading of the bitmap and another to that of the associate palette |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | hPalette := nHiWord( hBmpPal ) |
| --- | --- |

|  |  |
| --- | --- |

|  | hBitMap := nLoWord( hBmpPal ) |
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

|  | <nColors>It returns the number of entries that has the palette. In the case of a bitmap of 16 colors, logically it returns 16, and so forth for 256, 16 millions.. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****
******

|  | SOURCE\FUNCTION\FWBMP.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |