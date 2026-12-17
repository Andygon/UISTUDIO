**
****
**[](setballoon().htm)[](introduction.htm)[](setbkmode().htm)
| SetBkColor() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetBkColor( <hDC>, <nRGBColor> ) --> nPrevious |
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

|  | <hDC>Device context where we set the bacground color |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRGBColor>RGB background color |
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

|  | <nPrevious>Previous background color |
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

|  | local nPrevious |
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

|  | nPrevious := SetBkColor( hDC, CLR_GREEN ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | TextOut( hDC, 10, 10, "Text" ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | SetBkColor( hDC, nPrevious ) |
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