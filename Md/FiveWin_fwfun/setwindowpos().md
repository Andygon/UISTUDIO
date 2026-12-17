******
**[](setwindoworg().htm)[](introduction.htm)[](setwindowtext().htm)
| SetWindowPos() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | SetWindowPos( <hWnd>, <hWndInsertAfter>, <nRow>, <nCol>, <nWidth>, <nHeight>, <nFlags> ) --> lSuccess |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

******

|  | <hWnd>The handle of the window. |
| --- | --- |

|  |  |
| --- | --- |

********

|  | <hWndInsertAfter>Handle to the window to precede the positioned window in the Z order. This parameter must be a window handle or one of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

|  |  |
| --- | --- |

********

|  | <nRow>Specifies the new position of the left side of the window. |
| --- | --- |

|  |  |
| --- | --- |

********

|  | <nCol>Specifies the new position of the top of the window. |
| --- | --- |

|  |  |
| --- | --- |

********

|  | <nWidth>Specifies the new width of the window. |
| --- | --- |

|  |  |
| --- | --- |

********

|  | <nHeight>Specifies the new height of the window. |
| --- | --- |

|  |  |
| --- | --- |

********

|  | <nFlags>Specifies the window sizing and positioning flags. This parameter can be a combination of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

************

**

****

****
****
**

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

************

|  | <lSuccess>.t. if the function was successful, otherwise .f.. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
|  |  |
| --- | --- |

******
****
|  | SAMPLES\TESTTOP.PRG |
| --- | --- |

**
**
|  |  |
| --- | --- |

****
|  |  |
| --- | --- |

**
****
****
|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\WNDPOS.C |
| --- | --- |

|  |  |
| --- | --- |