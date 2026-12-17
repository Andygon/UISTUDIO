**
****
**[](lisdir().htm)[](introduction.htm)[](llfnmkdir().htm)
| Listen() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | Listen( <nSocket>, <nBackLog> ) --> nResult |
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

|  | <nSocket>Socket number |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nBackLog>The maximum length to which the queue of pending connections may grow. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | If no error occurs the function return 0,Otherwise, a value of SOCKET_ERROR is returned, and a specific error code may be retrieved by calling WSAGetLastError(). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****
******

|  | SOURCE\WINAPI\WINSOCK.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |