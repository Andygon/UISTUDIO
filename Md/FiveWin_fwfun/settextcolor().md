**
****
**[](settextalign().htm)[](introduction.htm)[](settextjustification().htm)
| SetTextColor() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetTextColor( <hDC>, <nClrText> ) --> nPrevColor |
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

******

|  | <nClrText>RGB color |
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

|  | <nPrevColor>Previous text color |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | local hDC |
| --- | --- |

|  |  |
| --- | --- |

|  | local nOldColor |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | hDC := oWnd:GetDC() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | nOldColor := SetTextColor( hDC, CLR_YELLOW ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | TextOut( hDC, 10, 10, "Hello" ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | SetTextColor( hDC, nOldColor ) |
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

****

|  | SOURCE\WINAPI\COLOR.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |