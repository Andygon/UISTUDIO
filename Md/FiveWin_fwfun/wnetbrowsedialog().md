**
****
**[](wnetaddconnection().htm)[](introduction.htm)[](wnetconnect().htm)
| WNetBrowseDialog() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | WNetBrowseDialog( <hWnd>, <nType>, <cPath> ) --> nRetCode |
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

|  | <hWnd>The handle of the window to be the parent of the dialogbox to display. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nType>The type of resources to browse: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | #define TYPE_DRIVE 1 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define TYPE_FILE 2 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define TYPE_PRINTER 3 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define TYPE_COMM 4 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

*****
***
|  | <nRetCode> |
| --- | --- |

*********
***
|  |  |
| --- | --- |

******
|  |  |
| --- | --- |

***
******
******
*******

|  | SAMPLES\\TestNet.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Net.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | WNetGetUser() WNetError() WNetGetErrorText() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |