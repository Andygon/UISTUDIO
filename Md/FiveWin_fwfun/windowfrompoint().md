**
****
**[](widthfline().htm)[](introduction.htm)[](winexec().htm)
| WindowFromPoint() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | WindowFromPoint( <nCol>, <nRow> ) --> hWnd |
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

|  | <nCol> <nRow>The point coordinates |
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

|  | <hWnd>The handle of the window where the point is. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | The WindowFromPoint function does not retrieve the handle of a hidden, disabled, or transparent window, even if the point is within the window. An application should use the ChildWindowFromPoint function for a nonrestrictive search. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\NewHelp.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

****

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ChildWindowFromPoint() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |