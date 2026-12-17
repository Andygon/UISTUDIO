**
****
**[](winexec().htm)[](introduction.htm)[](winuser().htm)
| WinHelp() | PreviousTopNext |
| --- | --- |

**
****
****
**

**
****
****
****

**

|  | WinHelp( cHelpFile, nHelpType, ncAditionalData ) --> lSuccess |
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

|  | cHelpFileName of the help file to use. Those files have HLP extension and use a Windows own format. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | nHelpTypeSelects the kind of service to execute. Windows offers multiple services through this function so it may be quite confusing to obtain all its posibilities. This is the reason why we have created Help...() functions, which are special functions based on WinHelp(). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | ncAditionalDataCertain parameters acording to the requested WinHelp() service. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

**

|  | Windows implements all its help system through WinHelp() function.This function calls WINHELP.EXE which is who manipulate HLP files. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Help.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |