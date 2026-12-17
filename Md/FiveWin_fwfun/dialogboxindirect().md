**
****
**[](devmode().htm)[](introduction.htm)[](dibdraw().htm)
| DialogBoxIndirect() | PreviousTopNext |
| --- | --- |

**

**

****

|  | DialogBoxIndirect( <hInstance>, <cMemTemplate>, <hWndOwner> ) --> nResult |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function creates and executes a Modal DialogBox from a Dialog Box template resource. |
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

|  | <hInstance>Identifies an instance of the module whose executable file contains the dialog box template. FiveWin supplies a GetResources() function that returns the Instance of the EXE or the handle of the resources DLL in use. |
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

|  | <nResult>The parameter supplied to the function EndDialog() used to terminate the execution of the Dialog Box. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Use FiveWin Classes and xBase commands. They are much more powerful and easy to manage. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Not provided. See SOURCE\\WINAPI\\Dlogbox.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | EndDialog() CreateDlg() CreateDlgI() DialogBox() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |