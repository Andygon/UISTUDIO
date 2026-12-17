**
****
**[](createcompatibledc().htm)[](introduction.htm)[](createdlgindirect().htm)
| CreateDC() | PreviousTopNext |
| --- | --- |

**

**

****

|  | CreateDC( <cDriver>, <cDevice>, <cOutPut>, <cInitData> ) --> hDC |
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

|  | <cDriver>MsDos filename of the device driver (i.e.: "Epson" ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cDevice>Name of the specific device to be supported ( i.e. "Epson FX-80" ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cOutPut>MsDos filename or device name of the physical output medium (file or output port) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cInitData>Additional information specific of that device. |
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

|  | <hDC>The handle of the device context just created. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | hDCs created with CreateDC() must be released with DeleteDC(), and hDCs created with GetDC() must be released with ReleaseDC(). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\DC.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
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

|  | DeleteDC() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |