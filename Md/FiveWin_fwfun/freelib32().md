**
****
**[](framedot().htm)[](introduction.htm)[](freelibrary().htm)
| FreeLib32() | PreviousTopNext |
| --- | --- |

****

|  | FreeLib32( <hInstance> ) --> lSuccess |
| --- | --- |

|  |  |
| --- | --- |

|  | This function decreases by one the reference count of the loaded library module. When the reference count reaches zero, the memory occupied by the module is freed. This library es a 32 bits library. |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <hInstance>The handle of the 32 bits DLL. It is the value returned by LoadLibrary(). |
| --- | --- |

|  |  |
| --- | --- |

**

**********
****
|  | <lSuccess>A logical value indicating that the operation was performed successfully. |
| --- | --- |

****
|  |  |
| --- | --- |

**
******

|  | SAMPLES\EMF.PRG |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\CALDLL32.C |
| --- | --- |

|  |  |
| --- | --- |