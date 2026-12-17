**
****
**[](cchr2data().htm)[](introduction.htm)[](cdlg2chr().htm)
| cCtrl2Chr() | PreviousTopNext |
| --- | --- |

**

**

****

|  | cCtrl2Chr( <nTop>, <nLeft>, <nBottom>, <nRight>, <nId>, <nStyle>, <cClassName>, <cCaption> ) --> cControlString |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function translates information from a windows control into a special string to be used for created memory windows resources templates. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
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

|  | <nTop>Control coordinates. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLeft>, |
| --- | --- |

|  |  |
| --- | --- |

***
***
|  | <nBottom> |
| --- | --- |

*********
***
|  |  |
| --- | --- |

*********
***
|  | <nRight> |
| --- | --- |

*********
***
|  |  |
| --- | --- |

*********
***
|  |  |
| --- | --- |

*********
***
|  |  |
| --- | --- |

************

|  | <nId>Control numeric ID identification. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nStyle>Control numeric style description. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cClassName>The control winapi class name. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cCaption>The caption of the control. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | A string with binary information that describes those values. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | It is used internally by FiveWin when creating DialogBoxes in runtime. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Ctl2Chr.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | See TControl:cToChar() METHOD. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |