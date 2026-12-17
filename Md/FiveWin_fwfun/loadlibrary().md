**
****
**[](loadlib32().htm)[](introduction.htm)[](loadmenu().htm)
| LoadLibrary() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | LoadLibrary( <cLibraryName> ) --> hInstance |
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

|  | <cLibraryName>The name of the DLL to load. |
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

|  | <hInstance>The handle of the DLL just loaded. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Windows searches for the library in this order: |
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

|  | 6 | The list of directories mapped in a network. |
| --- | --- | --- |

|  |  |
| --- | --- |

|  |  |  |
| --- | --- | --- |

|  | The return value is the instance handle of the loaded library module if the function is successful. Otherwise, it is an error value less than HINSTANCE_ERROR. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Errors |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | If the function fails, it returns one of the following error values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
**

**
****
****
****

**

|  | If the module has been loaded, LoadLibrary increments (increases by one) the module's reference count. If the module has not been loaded, the function loads it from the specified file. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | LoadLibrary increments the reference count for a library module each time an application calls the function. When it has finished using the module, the application should use the FreeLibrary function to decrement (decrease by one) the reference count. An application can use the GetProcAddress function to access functions in a library that was loaded using LoadLibrary. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\AutoLay.prg DllCall.prg DllClear.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Dll.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | FreeLibrary() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |