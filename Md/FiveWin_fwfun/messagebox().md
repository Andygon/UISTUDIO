**
****
**[](messagebeep().htm)[](introduction.htm)[](meterpaint().htm)
| MessageBox() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | MessageBox( <hWnd>, <cText>, <cTitle>, <nStyle> ) --> nRetValue |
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

|  | <hWnd>The handle of the container window of the messagebox dialog to be created. If it is 0, it will not have a container window. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cText>The message to be displayed. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cTitle>The dialogbox title to be displayed. Default value is "Error". |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nStyle>Specifies the contents and behavior of the DialogBox. This parameter can be a combination of the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

|  | #define MB_OK 0 // 0x0000 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_OKCANCEL 1 // 0x0001 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ABORTRETRYIGNORE 2 // 0x0002 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_YESNOCANCEL 3 // 0x0003 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_YESNO 4 // 0x0004 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_RETRYCANCEL 5 // 0x0005 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_TYPEMASK 15 // 0x000F |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ICONHAND 16 // 0x0010 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ICONQUESTION 32 // 0x0020 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ICONEXCLAMATION 48 // 0x0030 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ICONASTERISK 54 // 0x0040 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ICONMASK 240 // 0x00F0 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ICONINFORMATION MB_ICONASTERISK |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_ICONSTOP MB_ICONHAND |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_DEFBUTTON1 0 // 0x0000 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_DEFBUTTON2 256 // 0x0100 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_DEFBUTTON3 512 // 0x0200 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_DEFMASK 3840 // 0x0F00 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_APPLMODAL 0 // 0x0000 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_SYSTEMMODAL 4096 // 0x1000 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_TASKMODAL 8192 // 0x2000 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define MB_NOFOCUS 32768 // 0x8000 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | The return value is 0 if there is no enough memory to create the message box. Otherwise, it is one of the following menu-item valuesreturned by the dialogbox: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

|  | #define IDOK 1 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define IDCANCEL 2 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define IDABORT 3 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define IDRETRY 4 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define IDIGNORE 5 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define IDYES 6 |
| --- | --- |

|  |  |
| --- | --- |

|  | #define IDNO 7 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | If a message box has a Cancel button, the IDCANCEL value will be returned if either the ESC key is pressed or the Cancel button is selected. If themessage box has no Cancel button, pressing ESC has no effect. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | FiveWin supplies as built-in function the most common used messagebox styles. See Msg...() functions. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\TestMsg.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\MsgBox.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | MsgInfo() MsgAlert() MsgYesNo() MsgStop() MsgRetryCancel() MsgAbout() MsgBeep() MsgMeter() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |