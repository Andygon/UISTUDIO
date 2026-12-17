**
****
**[](moveget().htm)[](introduction.htm)[](movewindow().htm)
| MoveTo() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | MoveTo( <hDC>, <nCol>, <nRow> ) --> nLOldPos |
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

|  | <hDC>The handle of the device context where where are going to paint. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nCol>, <nRow>The coordinates where to start painting. |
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

|  | <nLOldPos>A numeric LONG ( four bytes ) value that stores the old position. The LOWORD( <nLOldValue> ) contains the old nCol and the HIWORD( <nLOldValue> ) contains the old nRow. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Some API GDI painting functions requires to previously determinate the position where to start painting. MoveTo() lets do that. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\Lines.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\MoveTo.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | LineTo() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |