**
****
**[](setcommstate().htm)[](introduction.htm)[](setcursor().htm)
| SetCurdrive() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetCurdrive( <cDrive> ) --> nil |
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

|  | <cDrive>A valid letter of drive |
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

|  | #include "fivewin.ch" |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | function main() |
| --- | --- |

|  |  |
| --- | --- |

|  | local oWnd |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | DEFINE WINDOW oWnd |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | @ 10, 10 BUTTON "ok" SIZE 50, 30 ; |
| --- | --- |

|  |  |
| --- | --- |

|  | OF oWnd ACTION SetCurDrive( "A" ) |
| --- | --- |

|  |  |
| --- | --- |

|  | @ 12, 10 BUTTON "ok" SIZE 50, 30 ; |
| --- | --- |

|  |  |
| --- | --- |

|  | OF oWnd ACTION Msginfo( CurDrive( ) ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ACTIVATE WINDOW oWnd |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Return nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\FUNCTION\DRIVES.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |