**
****
**[](cfreadline().htm)[](introduction.htm)[](cgetdir32().htm)
| cGetDir() | PreviousTopNext |
| --- | --- |

****

|  | cGetDir( <cTitle>, [<cInitDir>], <nClsId>, <cTitle2>, <nFlags> ) --> cDir |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <cTitle>Title of the dialog box |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cInitDir>Initial directory |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nClsId>ClsId of a special folder location |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cTitle2>Prompt of the folder selection tree |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFlags>Flags for setting the selection dialog behavior |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <cDir>Selected directory |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\GETDIR.PRG |
| --- | --- |

|  | // New cGetDir() function demo |
| --- | --- |

|  |  |
| --- | --- |

|  | function Main() |
| --- | --- |

|  |  |
| --- | --- |

|  | local cDirName := cGetDir() |
| --- | --- |

|  |  |
| --- | --- |

|  | MsgInfo( cDirName ) |
| --- | --- |

|  | MsgInfo( LFN2SFN( cDirName ) ) |
| --- | --- |

|  |  |
| --- | --- |

|  | return nil |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\GETDIR.C |
| --- | --- |

|  |  |
| --- | --- |