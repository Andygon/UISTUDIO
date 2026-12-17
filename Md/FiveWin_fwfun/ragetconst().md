**
****
**[](raenumentries().htm)[](introduction.htm)[](rageterror().htm)
| RaGetConSt() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | RaGetConSt( <hRas>, <aStatus> ) --> nil |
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

|  | <hRas>Handle of the current RAS conection |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aStatus>Array to recive status data |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Nothing |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | We will receive the data in the same array that we indicate as parameter. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | aStatus[1]Size in bytes of the structure RASCONSTATE.It is important to know it because later on we will have to use this structure. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | aStatus[2]It indicates the current state of the connection. Those value of special significance they are those of connection and disconection. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | aStatus[3]It indicates the reason of the failure |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ERROR_NOT_ENOUGH_MEMORY6 |
| --- | --- |

|  |  |
| --- | --- |

|  | ERROR_INVALID_HANDLE8 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | aStatus[4]Type of the current device: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | "modem" |
| --- | --- |

|  |  |
| --- | --- |

|  | "pad" |
| --- | --- |

|  |  |
| --- | --- |

|  | "switch" |
| --- | --- |

|  |  |
| --- | --- |

|  | "isdn" |
| --- | --- |

|  |  |
| --- | --- |

|  | "null" |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | aStatus[5]Name of the current device |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\CLASSES\TRAS.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\RASAPI.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |