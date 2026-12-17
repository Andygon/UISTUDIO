**
****
**[](drawstate().htm)[](introduction.htm)[](drawtextex().htm)
| DrawText() | PreviousTopNext |
| --- | --- |

**

**

****

|  | DrawText( <hDC>, <cText>, <aRect>, <nStyle> ) --> nTextHeight |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function draws formatted text into the given rectangle. It formats text by expanding tabs into appropriate spaces, aligning text to the left, right, or center of the rectangle, and breaking text into lines that fit within the rectangle. |
| --- | --- |

|  |  |
| --- | --- |

|  | The DrawText function uses the device context's selected font, text color, and background color to draw the text. Unless the DT_NOCLIP format is specified, DrawText clips the text so that the text does not appear outside the given rectangle. All formatting is assumed to have multiple lines unless the DT_SINGLELINE format is specified. |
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

|  | <hDC>The handle of the device context where to paint. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cText>The string to draw. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aRect>A Clipper array of four elements: { nTop, nLeft, nBottom, nRight } |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nStyle>The style to use for drawing the text: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Note that theDT_CALCRECT, DT_EXTERNALLEADING, DT_INTERNAL, DT_NOCLIP, and DT_NOPREFIXvalues cannot be used with theDT_TABSTOPvalue. |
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

|  | <nTextHeight>Specifies the height of the text if the function is successful. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Text.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | TextOut() ExtTextOut() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |