**
****
**[](settaskmanager().htm)[](introduction.htm)[](settextcolor().htm)
| SetTextAlign() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetTextAlign( <hDC>, <nAlignMode> ) --> nOldAlign |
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

|  | <hDC>Identifies the device context. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nAlignMode>A numeric value specifying the align mode: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The flags specify the relationship between a point and a rectangle that bounds the text. The point can be either the current position or coordinates specified by a text-output function (such as the ExtTextOut function). The rectangle that bounds the text is defined by the adjacent character cells in the text string. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The <nAlignMode> parameter can be one or more flags from the following three categories. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Choose only one flag from each category. The first category affects text alignment in the x-direction: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

|  | The second category affects text alignment in they-direction: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

|  | The third category determines whether the current position is updated when text is written: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

**
****
****
****

********

|  | <nOldAlign>The previous text-alignment settings, if the function is successful. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This align flags are used by the TextOut() and ExtTextOut() functions. |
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