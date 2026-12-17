**
****
**[](extractline().htm)[](introduction.htm)[](fattrib().htm)
| ExtTextOut() | PreviousTopNext |
| --- | --- |

****

|  | ExtTextOut( <hDC>, <nRow>, <nCol>, <aRect>, <cText>, <nStyle> ) --> lSucess |
| --- | --- |

|  |  |
| --- | --- |

|  | This function writes a character string within a rectangular region, using the currently selected font. |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <hDC>The handle of the device context. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRow>, <nCol>The coordinates where to paint inside the rect specified in aRect. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aRect>A 4 elements Clipper array, representing a rect: nTop, nLeft, nBottom, nRight |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cText>The text to draw. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nStyle>Specifies how to use the application-defined rectangle. This parameter can be one or more of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**************

**
********

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <lSuccess>A logical value indicating if the operation was successful. |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\Text.c |
| --- | --- |

|  |  |
| --- | --- |

****