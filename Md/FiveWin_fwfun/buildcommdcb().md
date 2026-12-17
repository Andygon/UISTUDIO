**
****
**[](btnpaint().htm)[](introduction.htm)[](c2hex().htm)
| BuildCommDCB() | PreviousTopNext |
| --- | --- |

**

**

****

|  | BuildCommDCB( <cInfoDef>, @<cDevBlock> ) --> lSuccess |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The BuildCommDCB function translates a device-definition string into appropriate serial Device Control Block (DCB) codes. |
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

|  | <cInfoDef>A string that specifies device-control information. The string has the same form as the parameters used in the MsDos mode command. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cDevBlock>A string passed by reference that will receive the translated string. Its structure defines the control settings for the serial-communications device. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | .t. if everything was ok. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This is a WinApi communication function. |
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

|  | SOURCE\\WINAPI\\comm.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
**