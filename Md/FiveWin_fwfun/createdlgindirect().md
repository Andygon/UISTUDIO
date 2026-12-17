**
****
**[](createdc().htm)[](introduction.htm)[](createenhmetafile().htm)
| CreateDlgIndirect() | PreviousTopNext |
| --- | --- |

**

**

****

|  | CreateDlgIndirect( <hInstance>, <cMemTemplate>, <hWndOwner> ) --> hDlg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function creates a modeless dialog box from a dialog box template in memory. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function is used when a modeless dialog box is created from source code. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Use FiveWin classes instead of managing these functions directly. Classes give you much more power and they are much easier to use. |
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

|  | <hInstance>Identifies an instance of the module that will create the Dialog Box. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cMemTemplate>A string that contains the binary description of the Dialog Box template. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hWndOwner>The handle of the window which is the owner of the DialogBox. By default it is GetActiveWindow(). |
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

|  | <hDlg>The handle ( like hWnd ) of the Dialog Box. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Not provided. See SOURCE\\WINAPI\\DlogBox.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | CreateDlg() DialogBox() DialogBoxIndirect() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |