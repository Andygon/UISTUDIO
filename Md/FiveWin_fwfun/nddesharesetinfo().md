**
****
**[](nddesharedel().htm)[](introduction.htm)[](ndlgbox().htm)
| NDdeShareSetInfo() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | NDdeShareSetInfo( <cServer>, <cName>, <nLevel>, <aNDdeShareInfo> ) --> nRetCode |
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

|  | <cServer>Server name where the data will be modified |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cName>Name of share cuya información va a ser modificada |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLevel>Info level must be 2 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aNDdeShareInfo>Address of NDDESHAREINFO |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | If the operation is executed with success the function returns NDDE_NO_ERROR 0 . In another case a will be returned code of error that we will be able to decipher calling to the function NDdeGetErrorString. |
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

|  | SOURCE\WINAPI\NDDEAPI.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |