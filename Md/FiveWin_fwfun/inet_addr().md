**
****
**[](importrawfile().htm)[](introduction.htm)[](inportbyte().htm)
| Inet_Addr() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | Inet_Addr( <cIPAddress> ) --> nAddress |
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

|  | <cIPAddress>Address IP in string format "nnn.nnn.nnn.nnn" |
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

|  | nAddressAddress IP converted |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | If no error occurs, inet_addr()returns an unsigned long containing a suitable binary representation of the Internet address given. If the passed-in string does not contain a legitimate Internet address, for example if a portion ofan "a.b.c.d" address exceeds 255, inet_addr()returns the value INADDR_NONE. |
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