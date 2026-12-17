**
****
**[](setscrollrange().htm)[](introduction.htm)[](settaskmanager().htm)
| SetSockOpt() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetSockOpt( <nSocket>, <nLevel>, <nOptName> ) --> lSuccess |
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

|  | <nSocket>Socket number |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLevel>Level at which the option is defined. Are: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | SOL_SOCKET 65535 |
| --- | --- |

|  |  |
| --- | --- |

|  | IPPROTO_TCP 6 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nOptName>The socket option for which the value is to be set |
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

|  | <lSuccess>Return true if the function is success. Otherwise return false and the error code may be retrieved by calling WSAGetLastError(). |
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