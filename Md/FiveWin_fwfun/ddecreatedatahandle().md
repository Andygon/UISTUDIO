******
**[](ddeconnect().htm)[](introduction.htm)[](ddecreatestringhandle().htm)
| DDECreateDataHandle() | PreviousTopNext |
| --- | --- |

****

|  | DDECreateDataHandle( <hInst>, <cBuffer>, <nLen>, <nOffset>, <nItem>, <nClipFmt>, <nFlags> ) --> hData |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <hInst>Instance identifier. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cBuffer>The buffer of data to be copied to the DDE object. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLen>The amount of bytes to copy from the buffer. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nOffset>The offset, in bytes, from the beginning of the buffer. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nItem>The handle of a string previously created by a call to DDECreateStringHandle(). |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nClipFmt>Clipboard data format. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFlags>Specifies the creation flags. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
|  |  |
| --- | --- |

**********

|  | <hData>The data handle. Zero in case of failure. |
| --- | --- |

|  |  |
| --- | --- |

**

**

|  | SOURCE\WINAPI\DDEML.C |
| --- | --- |

|  |  |
| --- | --- |