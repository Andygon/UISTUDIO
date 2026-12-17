**
****
**[](windowfrompoint().htm)[](introduction.htm)[](winhelp().htm)
| WinExec() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | WinExec( <nCmdLine>, <nCmdShow> ) --> hInstance |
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

|  | <nCmdLine>A string that contains the command line to execute. If it does not contains a path, then Windows searches in this order: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 1 | The current directory. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 2 | The Windows directory (the directory containing WIN.COM); the GetWinDir() function retrieves the path of this directory. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 3 | The Windows system directory (the directory containing such system files as GDI.EXE); the GetSysDir() function retrieves the path of this directory. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 4 | The directory containing the executable file for the current task; the GetModuleFileName function retrieves the path of this directory. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 5 | The directories listed in the PATH environment variable. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | 6 | The directories mapped in a network. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nCmdShow>Specifies how the windows application has to be shown. See ShowWindow() for a description of all possible values. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****
****
********

|  | <hInstance>The return value identifies the instance of the loaded module, if the function is successful. Otherwise, the return value is an error value less than 32: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | The LoadModule() function provides an alternative method for running an application. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\FwBrow.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | SOURCE\\WINAPI\\WinExec.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | ShowWindow() LoadModule() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |