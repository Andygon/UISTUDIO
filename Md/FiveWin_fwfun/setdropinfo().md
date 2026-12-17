**
****
**[](setdeskwallpaper().htm)[](introduction.htm)[](setfclipdata().htm)
| SetDropInfo() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetDropInfo( uInfo ) --> nil |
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

|  | <uInfo>Information of any type that one will keep in mind when you liberated the button of the mouse on some object of the window. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | When we begin a process Drag & Drop is convenient to include an additional information to evaluate in the one moment of liberating the mouse (Drop) on a control or window of our application. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | oBtn:bDragBegin = { | nRow, nCol, nKeyFlags | ; |
| --- | --- |

|  |  |
| --- | --- |

|  | SetDropInfo( Time() ),; |
| --- | --- |

|  |  |
| --- | --- |

|  | oWnd:SetMsg( "Dragging operation" ) } |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ... |
| --- | --- |

|  |  |
| --- | --- |

|  | ... |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | oLbx:bDropOver = { | uDropInfo, nRow, nCol, nKeyFlags | ; |
| --- | --- |

|  |  |
| --- | --- |

|  | oLbx:Add( uDropInfo ), MsgBeep() } |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\TESTDRP3.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\CLASSES\WINDOW.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |