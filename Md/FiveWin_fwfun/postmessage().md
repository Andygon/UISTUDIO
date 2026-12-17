**
****
**[](polypolygon().htm)[](introduction.htm)[](postquitmessage().htm)
| PostMessage() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | PostMessage( <hWnd>, <nMsg>, <nWParam>, <nLParam> ) --> lSuccess |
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

|  | <hWnd>Identifies the window to which the message will be posted. If this parameter is HWND_BROADCAST (-1), the message will be posted to all top level windows, including disabled or invisible unowned windows. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nMsg>Specifies the message to be posted. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nWParam>Specifies 16 bits of aditional information. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLParam>Specifies 32 bits of aditional information. |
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

|  | <lSuccess>A logical value indicating if the operation was successfull. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\CLASSES\\Window METHOD PostMsg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\PostMsg.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SendMessage() PeekMessage() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |