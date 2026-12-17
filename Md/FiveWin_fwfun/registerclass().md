**
****
**[](regenumvalue().htm)[](introduction.htm)[](regopenkey().htm)
| RegisterClass() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | RegisterClass( <cClassName>, <nStyle>, <nClsExtra>, <nWndExtra>, <hCursor>, <hBrush>, <cMenuName>, <nWndProc> ) --> lSuccess |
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

|  | <cClassName>Specifies the name of the new class |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nStyle>Specifies the class style. These styles can be combined by using the bitwise OR operator. This can be any combination of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nClsExtra>Specifies the number of bytes to allocate following the window class structure. These bytes are initialized to 0. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nWndExtra>Specifies the number of bytes to allocate following the window instance. Those bytes are initialized to 0. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hCursor>Identifies the class cursor. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hBrush>Identifies the class background brush. By default FiveWin assigns drak gray color brush. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cMenuName>Identifies the name of a resource menu. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nWndProc>A pointer to the window procedure. By default FiveWin uses DefWindowProc(). |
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

|  | <lSuccess>If the class is registered successfully. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | FiveWin manages all these functions automatically. We just provide here its description with the intention that you get a better understanding, but we insist on the idea that you let FiveWin manage all these. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\CLASSES\\Window METHOD Register() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\RegClass.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Class TWindow METHOD Register |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |