**
****
**[](msgdate().htm)[](introduction.htm)[](msginfo().htm)
| MsgGet() | PreviousTopNext |
| --- | --- |

****

|  | MsgGet( <cTitle>, <cText>, @<uVar> [,<cBmpFile>] [,<cResName>] ) --> lOk |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <cTitle>The title of the DialogBox. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cText>The text of the SAY besides the GET. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <uVar>Any variable value passed by reference. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cBmpFile>The name of a BMP file to display besides the GET. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cResName>The name of a BMP resource to display besides the GET. |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <lOk>A logical value indicating if the user selected Ok (.t.) or Cancel (.f.). The modified value is stored in the same <uVar> provided by reference. |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This is a very useful function to quickly display a DialogBox with a GET to accept some user info input. Using MsgGet() you avoid designing a DialogBox, defining it and activating it just for this same purpose. MsgGet() speed up some basic user input. |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES-->TestMsg.prg |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\FUNCTION\MsgGet.prg |
| --- | --- |

|  |  |
| --- | --- |

****

|  | MsgAlert() MsgInfo() MsgStop() MsgYesNo() MsgBeep() MsgRetryCancel() MsgAbout() MsgBeep() |
| --- | --- |

|  |  |
| --- | --- |