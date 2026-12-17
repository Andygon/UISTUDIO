**
****
**[](setbkcolor().htm)[](introduction.htm)[](setblackpen().htm)
| SetBkMode() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetBkMode( <hDC>, <nMode> ) --> nPrevius |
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

|  | <nMode>Background mode to be set. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | OPAQUE 2 |
| --- | --- |

|  |  |
| --- | --- |

|  | TRANSPARENT 1 |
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

|  | <nPrevious>Previous background mode |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | hDC := oWnd:GetDC() |
| --- | --- |

|  |  |
| --- | --- |

|  | nOldMode := SetBkMode( hDC, TRANSPARENT ) |
| --- | --- |

|  |  |
| --- | --- |

|  | TextOut( hDC, 10, 10, "Test" ) |
| --- | --- |

|  |  |
| --- | --- |

|  | SetBkMode( hDC, nOldMode ) |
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