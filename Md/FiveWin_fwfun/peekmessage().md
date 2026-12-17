**
****
**[](peekbyte().htm)[](introduction.htm)[](peekword().htm)
| PeekMessage() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | PeekMessage( @<cMsg>, <hWnd>, <nFilterFirst>, <nFilterLast>, <nRemove> ) --> lSuccess |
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

|  | <cMsg>A string supplied by reference, where FiveWin will place a MSG struct in a string format. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hWnd>Identifies a window whose messages are to be examined |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFilterFirst> <nFilterLast>Specifies the first and last values in the range of messages to be examined |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRemove>Specifies how messages are handled |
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

|  | <lSuccess>A logical value indicating if the operation was successfully. The result is stored by reference inside <cMsg> |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This functions are automatically managed by FiveWin. We just document them here with the wish of a better understanding, but we stress on the idea that you should let FiveWin manage all these complexity. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\PeekMsg.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |