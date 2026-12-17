**
****
**[](sendbinary().htm)[](introduction.htm)[](serverip().htm)
| SendMessage() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SendMessage( <hWnd>, <nMsg>, <nWParam>, <nLParam> ) --> nLResult |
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

|  | <hWnd>Identifies the handle of the window to which the message will be sent. If this parameter is HWND_BROADCAST (-1) then it is sent to all windows. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nMsg>Specifies the message to be sent |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nWParam>A numeric value specifying 16 bits of additional message dependant information. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLParam>A numeric value specifying 32 bits of additional message dependant information. |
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

|  | <nLResult>The result of the message processing and depends on the message sent. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\EndApp.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\SendMsg.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | PostMessage() PeekMessage() CLASS TWindow:SendMsg() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |