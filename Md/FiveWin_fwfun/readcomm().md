**
****
**[](readbitmap().htm)[](introduction.htm)[](readevent().htm)
| ReadComm() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | ReadComm( <nIdComm>, @<cBuffer> ) --> nBytesRead |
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

|  | <nIdComm>A numeric identifier for that opened device. 0 if there was an error. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cBuffer>A string variable supplied by reference where ReadComm() will place the read bytes.The length of the initial supplied value specifies the wished number of bytes to be read.You may use, i.e., Space( ... ) to initialize this buffer. |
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

|  | <nBytesRead>The number of bytes read. 0 if there was an error. Use GetCommError() to determine the cause of the error. |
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

****

|  | OpenComm() WriteComm() CloseComm() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |