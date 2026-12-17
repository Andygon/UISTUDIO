**
****
**[](closeclipboard().htm)[](introduction.htm)[](closeenhmetafile().htm)
| CloseComm() | PreviousTopNext |
| --- | --- |

**

**

****

|  | CloseComm( <nDeviceId> ) --> lSuccess |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The CloseComm function closes the specified communications device and frees any memory allocated for the device's transmission and receiving queues. All characters in the output queue are sent before the communications device is closed. |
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

|  | <nDeviceId>Specifies the device to be closed. The OpenComm function returns this value. |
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

|  | <lSuccess>A logical value indicating if the operation was successful. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | See SAMPLES\\TestComm.prg |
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

****

|  | OpenComm() WriteComm() ReadComm() BuildCommDcb()SetCommStat() FlushComm() GetCommError() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |