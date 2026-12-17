**
****
**[](freelib32().htm)[](introduction.htm)[](freeresources().htm)
| FreeLibrary() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | FreeLibrary( <hInstance> ) --> nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function decreases by one the reference count of the loaded library module. When the reference count reaches zero, the memory occupied by the module is freed. |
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

|  | <hInstance>The handle of the DLL. It is the value returned by LoadLibrary(). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Nothing. |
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

|  | LoadLibrary() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |