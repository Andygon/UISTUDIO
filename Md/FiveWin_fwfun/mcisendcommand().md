**
****
**[](mcigeterrorstring().htm)[](introduction.htm)[](mcisendstring().htm)
| MCISendCommand() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | MCISendCommand( <nIdDev>, <cCommand>, <nFlags>, <cParam> ) --> nError |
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

|  | <nIdDev>Identifier of device to recive the command |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cCommand>Command message |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFlags>Flags for the command |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cParam>Strings of parameters |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Return a 0 if the function is success without errors. In otherwise the error one will have to discover with the function mciGetErrorString. |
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

|  | SOURCE\WINAPI\MCI.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |