**
****
**[](floodfill().htm)[](introduction.htm)[](fmimedec().htm)
| FlushComm() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | FlushComm( <nIdComDev>, <nQueue> ) --> nReturn |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function flushes all characters from the transmision or receiving queue of the specified communications device. |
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

|  | <nIdComDev>Identifies the communication device to be flushed. The OpenComm function returns this value. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nQueue>Specifies the queue to be flushed. If this parameter is zero, the transmision queue is flushed. If the parameter is 1, the receiving queue is flushed. |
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

|  | <nReturn>The return value is zero if the function is sucessfull. It is less than zero if nIdComDev is not a valid device or if nQueue is not a valid device. The return value is positive if there is an error for the specified device. For a list of the possible error values, see the GetCommError function. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\TestComm.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Comm.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | GetCommError() OpenComm() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |